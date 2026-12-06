extension Swift.Set<String> {

    @inlinable
    public static var swift: Reserved {
        .init()
    }

    public struct Reserved {
        @usableFromInline
        internal init() {}
    }
}

extension Swift.Set<String>.Reserved {

    /// The words The Swift Programming Language reserves, which an identifier
    /// must escape with backticks: declaration, statement, expression and type
    /// keywords.
    public static let keywords: Set<String> = [
        "associatedtype", "borrowing", "class", "consuming", "deinit", "enum",
        "extension", "fileprivate", "func", "import", "init", "inout", "internal",
        "let", "nonisolated", "open", "operator", "private", "precedencegroup",
        "protocol", "public", "rethrows", "static", "struct", "subscript",
        "typealias", "var",
        "break", "case", "catch", "continue", "default", "defer", "do", "else",
        "fallthrough", "for", "guard", "if", "in", "repeat", "return", "throw",
        "switch", "where", "while",
        "Any", "as", "await", "false", "is", "nil", "self", "Self", "super",
        "throws", "true", "try",
    ]

    @inlinable
    public func escape(_ identifier: String) -> String {
        Set<String>.Reserved.keywords.contains(identifier) ? "`\(identifier)`" : identifier
    }
}
