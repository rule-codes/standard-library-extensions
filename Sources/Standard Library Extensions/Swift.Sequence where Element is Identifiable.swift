extension Swift.Sequence where Element: Identifiable {

    @inlinable
    public static func first(_ sequence: Self, id: Element.ID) -> Element? {
        sequence.first { $0.id == id }
    }

    @inlinable
    public func first(id: Element.ID) -> Element? {
        Self.first(self, id: id)
    }
}
