extension Swift.Sequence where Element: Comparable {

    @inlinable
    @_disfavoredOverload
    public func min(count: Int) -> [Element] {
        min(count: count, by: <)
    }

    @inlinable
    @_disfavoredOverload
    public func max(count: Int) -> [Element] {
        max(count: count, by: <)
    }

    @inlinable
    @_disfavoredOverload
    public func extremes() -> (min: Element, max: Element)? {
        extremes(by: <)
    }
}
