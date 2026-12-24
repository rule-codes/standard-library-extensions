extension Swift.Sequence where Element: Identifiable {

    @inlinable
    @_disfavoredOverload
    public static func first(_ sequence: Self, id: Element.ID) -> Element? {
        sequence.first { $0.id == id }
    }

    @inlinable
    @_disfavoredOverload
    public func first(id: Element.ID) -> Element? {
        Self.first(self, id: id)
    }
}
