#if !hasFeature(Embedded)
    extension Swift.Mirror {
        /// The bytes of a value's structure as reflection shows it, the same in every process and every run: a key
        /// for the value that outlives the process, which `Hasher` is not.
        ///
        /// A value of a `Swift.Mirror.Canonical` type is written as the value it gives for itself. Each part is
        /// written with its type's name, so values of different types never meet. A number, a truth value, and a
        /// structure or tuple of them with no byte between its fields is written as its memory; a string as its UTF-8; an array of such parts as its
        /// elements' memory; a dictionary or set with its members in the order of their own bytes, never the
        /// order of the process's hashing; an enum with its case, a case without a payload as its one byte of memory, its raw value or its name; anything else as its stored properties, one by
        /// one, through `Mirror`. A reference already on the way down is written as how far up it is. An array of
        /// 256 bytes or more is written on its own, as a block that does not depend on what was written before it,
        /// and a block equal to one written before as which one that was: the bytes are a function of the value
        /// alone, the same whether its arrays share storage or are copies, and sharing only makes writing faster.
        ///
        /// Two values with equal bytes are equal in every stored property reflection shows. The reverse does not
        /// hold: equal values whose memory differs (`0.0` and `-0.0`, padding between fields, two spellings of
        /// one string) give different bytes. The value is nil when reflection cannot show it whole: a function,
        /// a type with its own `customMirror` from outside the standard library, or a value whose state has no
        /// stored property to show. A pointer is written as its address, which is not its pointee.
        public static func bytes<Subject>(of subject: Subject) -> [UInt8]? {
            if Writer.isLeaf(Subject.self) {
                var bytes: [UInt8] = []
                bytes.reserveCapacity(Writer.leafCount(Subject.self))
                Writer.leaf(subject) { bytes.append($0) }
                return bytes
            }
            let structure = Writer()
            guard structure.write(subject) else { return nil }
            return structure.bytes
        }

        /// `bytes(of:)` handed to `sink` a piece at a time as they are written, rather than gathered: the pieces
        /// are the bytes, in order. False, after some pieces perhaps, where `bytes(of:)` is nil.
        public static func bytes<Subject>(of subject: Subject, into sink: (borrowing Span.Raw) -> Void) -> Bool {
            if Writer.isLeaf(Subject.self), case let count = Writer.leafCount(Subject.self), count <= 64 {
                var buffer = InlineArray<64, UInt8>(repeating: 0)
                var index = 0
                Writer.leaf(subject) { byte in
                    buffer[index] = byte
                    index += 1
                }
                sink(buffer.span.extracting(0..<count).bytes)
                return true
            }
            return withoutActuallyEscaping(sink) { sink in
                let structure = Writer(sink: sink)
                guard structure.write(subject) else { return false }
                structure.flush()
                return true
            }
        }
    }
    extension Swift.Mirror {
        /// A value as text a person reads, the same in every process and every run: a structure or class as its type's
        /// name and its stored properties, an enum as its case, a tuple, array, set and dictionary as their parts,
        /// an optional as what it holds or `nil`, and a string or character as its literal. One part stays on one
        /// line; several go one to a line, indented two spaces a level. A set's members and a dictionary's entries
        /// are sorted by their own text, never by the process's hashing. Type names are written as
        /// `name(of:)` writes them.
        public static func text<Subject>(of subject: Subject) -> String {
            if isNumberOrTruth(Subject.self) { return String(describing: subject) }
            return text(subject, indent: "")
        }

        /// A type's name as a person writes it: without module names, `T?` for an optional, `[T]` for an array and
        /// `[K: V]` for a dictionary.
        public static func name(of type: Any.Type) -> String {
            let name = _typeName(type, qualified: true)
            let count = name.utf8.count
            return withUnsafeTemporaryAllocation(of: UInt8.self, capacity: count) { first in
                withUnsafeTemporaryAllocation(of: UInt8.self, capacity: count) { second in
                    var source = unsafe first
                    var target = unsafe second
                    var length = 0
                    for byte in name.utf8 {
                        unsafe source[length] = byte
                        length += 1
                    }
                    var changed = false
                    func step(_ rewrite: (UnsafeMutableBufferPointer<UInt8>, Int, UnsafeMutableBufferPointer<UInt8>) -> Int?) -> Bool {
                        guard let written = unsafe rewrite(source, length, target) else { return false }
                        unsafe swap(&source, &target)
                        length = written
                        changed = true
                        return true
                    }
                    _ = unsafe step(Name.unknownContexts)
                    for _ in 0..<10 {
                        let optional = unsafe step(Name.optionals)
                        let array = unsafe step(Name.arrays)
                        let dictionary = unsafe step(Name.dictionaries)
                        guard optional || array || dictionary else { break }
                    }
                    _ = unsafe step(Name.modules)
                    guard changed else { return name }
                    return unsafe String(decoding: UnsafeBufferPointer(rebasing: source[..<length]), as: UTF8.self)
                }
            }
        }
    }

    extension Swift.Mirror {
        private static func text(_ value: Any, indent: String) -> String {
            switch value {
            case let string as String:
                return string.debugDescription

            case let character as Character:
                return String(character).debugDescription

            default:
                break
            }
            let mirror = Mirror(reflecting: value)
            switch mirror.displayStyle {
            case .optional:
                guard let wrapped = mirror.children.first else { return "nil" }
                return text(wrapped.value, indent: indent)

            case .collection:
                return block(
                    open: "[",
                    close: "]",
                    empty: "[]",
                    children: mirror.children.enumerated().map { ("[\($0.offset)]: ", $0.element.value) },
                    indent: indent
                )

            case .set:
                let elements = mirror.children.map { text($0.value, indent: indent + "  ") }.sorted()
                guard !elements.isEmpty else { return "Set([])" }
                return "Set([\n" + elements.map { "\(indent)  \($0)" }.joined(separator: ",\n") + "\n\(indent)])"

            case .dictionary:
                let entries = mirror.children
                    .map { child -> (String, String) in
                        let pair = Array(Mirror(reflecting: child.value).children)
                        return (text(pair[0].value, indent: indent + "  "), text(pair[1].value, indent: indent + "  "))
                    }
                    .sorted { $0.0 < $1.0 }
                guard !entries.isEmpty else { return "[:]" }
                return "[\n" + entries.map { "\(indent)  \($0.0): \($0.1)" }.joined(separator: ",\n") + "\n\(indent)]"

            case .enum:
                guard let payload = mirror.children.first else {
                    return ".\(String(describing: value))"
                }
                let name = payload.label ?? String(describing: value)
                let fields = Mirror(reflecting: payload.value)
                if fields.displayStyle == .tuple {
                    return ".\(name)"
                        + block(
                            open: "(",
                            close: ")",
                            empty: "()",
                            children: fields.children.map { ($0.label.flatMap(tupleLabel) ?? "", $0.value) },
                            indent: indent
                        )
                }
                return ".\(name)" + block(open: "(", close: ")", empty: "()", children: [("", payload.value)], indent: indent)

            case .tuple:
                return block(
                    open: "(",
                    close: ")",
                    empty: "()",
                    children: mirror.children.map { ($0.label.flatMap(tupleLabel) ?? "", $0.value) },
                    indent: indent
                )

            case .struct, .class:
                return name(of: type(of: value))
                    + block(
                        open: "(",
                        close: ")",
                        empty: "()",
                        children: mirror.children.map { ($0.label.map { "\($0): " } ?? "", $0.value) },
                        indent: indent
                    )

            default:
                return String(describing: value)
            }
        }

        /// Whether a type is one of the standard library's integers, its `Double` or `Float`, or `Bool`, whose text is
        /// what `String(describing:)` gives, as reflection shows it with no parts.
        private static func isNumberOrTruth<Subject>(_ type: Subject.Type) -> Bool {
            switch type {
            case is Int.Type, is Int8.Type, is Int16.Type, is Int32.Type, is Int64.Type,
                is UInt.Type, is UInt8.Type, is UInt16.Type, is UInt32.Type, is UInt64.Type,
                is Double.Type, is Float.Type, is Bool.Type:
                true

            default:
                false
            }
        }

        private static func tupleLabel(_ label: String) -> String? {
            label.hasPrefix(".") ? nil : "\(label): "
        }

        private static func block(
            open: String,
            close: String,
            empty: String,
            children: [(String, Any)],
            indent: String
        ) -> String {
            guard !children.isEmpty else { return empty }
            let inner = children.map { "\($0.0)\(text($0.1, indent: indent + "  "))" }
            if inner.count == 1, !inner[0].contains("\n") {
                return "\(open)\(inner[0])\(close)"
            }
            return "\(open)\n" + inner.map { "\(indent)  \($0)" }.joined(separator: ",\n") + "\n\(indent)\(close)"
        }
    }
#endif
