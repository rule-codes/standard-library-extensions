extension Swift.String {

    @resultBuilder
    public enum Builder {

        @inlinable
        public static func buildExpression<S: StringProtocol>(_ expression: S) -> String {
            String(expression)
        }

        @inlinable
        public static func buildExpression<S: StringProtocol>(_ expression: S?) -> String {
            expression.map { String($0) } ?? ""
        }

        @inlinable
        public static func buildPartialBlock(first: String) -> String {
            first
        }

        @inlinable
        public static func buildPartialBlock(first: Void) -> String {
            ""
        }

        @inlinable
        public static func buildPartialBlock(first: Never) -> String {}

        @inlinable
        public static func buildPartialBlock(accumulated: String, next: String) -> String {
            if accumulated.isEmpty {
                next
            } else {
                accumulated + "\n" + next
            }
        }

        @inlinable
        public static func buildBlock() -> String {
            ""
        }

        @inlinable
        public static func buildOptional(_ component: String?) -> String {
            component ?? ""
        }

        @inlinable
        public static func buildEither(first: String) -> String {
            first
        }

        @inlinable
        public static func buildEither(second: String) -> String {
            second
        }

        @inlinable
        public static func buildArray(_ components: [String]) -> String {
            components.joined(separator: "\n")
        }

        @inlinable
        public static func buildLimitedAvailability(_ component: String) -> String {
            component
        }
    }
}

extension Swift.String {

    @inlinable
    public init(@Builder _ builder: () -> String) {
        self = builder()
    }
}

extension Swift.String {

    /// The lines, without their line breaks and without empty lines.
    @inlinable
    public var lines: [String] {
        pieces { $0.isNewline }
    }

    /// The words: the runs of characters that are not white space.
    @inlinable
    public var words: [String] {
        pieces { $0.isWhitespace }
    }

    /// The runs of characters between separators, as `split(whereSeparator:)` gives them, in one array made at
    /// its size: the runs are counted first.
    @inlinable
    func pieces(separatedBy isSeparator: (Character) -> Bool) -> [String] {
        var count = 0
        var inside = false
        for character in self {
            let separates = isSeparator(character)
            if !separates, !inside { count += 1 }
            inside = !separates
        }
        var pieces: [String] = []
        pieces.reserveCapacity(count)
        var start: Index?
        var index = startIndex
        while index < endIndex {
            if isSeparator(self[index]) {
                if let first = start { pieces.append(String(self[first..<index])) }
                start = nil
            } else if start == nil {
                start = index
            }
            formIndex(after: &index)
        }
        if let first = start { pieces.append(String(self[first..<endIndex])) }
        return pieces
    }
}
