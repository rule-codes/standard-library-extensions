extension Swift.Dictionary where Key: Swift.Sendable {
    @frozen public struct Duplicate: Swift.Error, Swift.Equatable {
        public let key: Key

        @inlinable
        public init(key: Key) {
            self.key = key
        }
    }
}

extension Swift.Dictionary.Duplicate: Swift.Hashable {}
