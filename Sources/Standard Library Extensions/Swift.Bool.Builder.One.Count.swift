extension Swift.Bool.Builder.One {

    @frozen public enum Count: Swift.Hashable, Swift.Sendable {

        case none

        case one

        case several
    }
}

extension Swift.Bool.Builder.One.Count {

    @inlinable
    func adding(_ other: Self) -> Self {
        switch (self, other) {
        case (.none, _): other
        case (_, .none): self
        default: .several
        }
    }
}
