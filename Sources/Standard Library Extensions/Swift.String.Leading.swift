extension Swift.String {

    /// The leading part of a string that `uppercased(_:)` or `lowercased(_:)` changes; the rest is kept as it is.
    public enum Leading: Swift.Sendable, Swift.Hashable {

        /// The first character.
        case first

        /// The first word of a camel-case name. To uppercase, the leading run of lowercase letters
        /// (`urlRequest` becomes `URLRequest`). To lowercase, the leading run of capitals, less its last capital when
        /// the run has two or more and more text follows, because that capital starts the next word (`URLRequest`
        /// becomes `urlRequest`, `Request` becomes `request`).
        case word
    }
}
