extension Swift.StringProtocol {

    @inlinable
    @_disfavoredOverload
    public static func removing(_ string: Self, prefix: some StringProtocol) -> SubSequence? {
        string.hasPrefix(prefix) ? string.dropFirst(prefix.count) : nil
    }

    @inlinable
    @_disfavoredOverload
    public func removing(prefix: some StringProtocol) -> SubSequence? {
        Self.removing(self, prefix: prefix)
    }

    @inlinable
    public func uppercased(_ leading: Swift.String.Leading) -> String {
        let head =
            switch leading {
            case .first: prefix(1)
            case .word: prefix(while: { $0.isLowercase })
            }
        return head.uppercased() + self[head.endIndex...]
    }

    @inlinable
    public func lowercased(_ leading: Swift.String.Leading) -> String {
        let head: SubSequence
        switch leading {
        case .first:
            head = prefix(1)

        case .word:
            let capitals = prefix(while: { $0.isUppercase })
            let isWhole = capitals.endIndex == endIndex || capitals.dropFirst().isEmpty
            head = isWhole ? capitals : capitals.dropLast()
        }
        return head.lowercased() + self[head.endIndex...]
    }
}
