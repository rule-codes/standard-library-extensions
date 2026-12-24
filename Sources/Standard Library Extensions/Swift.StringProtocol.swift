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
        let count: Int
        switch leading {
        case .first:
            count = isEmpty ? 0 : 1

        case .word:
            count = prefix(while: \.isLowercase).count
        }
        return prefix(count).uppercased() + dropFirst(count)
    }

    @inlinable
    public func lowercased(_ leading: Swift.String.Leading) -> String {
        let count: Int
        switch leading {
        case .first:
            count = isEmpty ? 0 : 1

        case .word:
            let capitals = prefix(while: \.isUppercase).count
            count = capitals > 1 && capitals < self.count ? capitals - 1 : capitals
        }
        return prefix(count).lowercased() + dropFirst(count)
    }
}
