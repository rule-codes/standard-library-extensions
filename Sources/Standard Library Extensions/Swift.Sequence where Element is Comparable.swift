extension Swift.Sequence where Element: Comparable {

    @inlinable
    public func min(count: Int) -> [Element] {
        min(count: count, by: <)
    }

    @inlinable
    public func max(count: Int) -> [Element] {
        max(count: count, by: <)
    }

    @inlinable
    public func extremes() -> (min: Element, max: Element)? {
        extremes(by: <)
    }
}
