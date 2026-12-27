extension Swift.InlineArray {
    @inlinable
    public init?(_ elements: some Swift.Sequence<Element>) {
        var rest = elements.makeIterator()
        do throws(Shortage) {
            self = try InlineArray { (_: Int) throws(Shortage) -> Element in
                guard let element = rest.next() else { throw Shortage() }
                return element
            }
        } catch {
            return nil
        }
        guard rest.next() == nil else { return nil }
    }
}
