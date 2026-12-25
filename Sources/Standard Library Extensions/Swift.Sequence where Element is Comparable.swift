extension Swift.Sequence where Element: Comparable {

    @inlinable
    @_disfavoredOverload
    public func extremes() -> (min: Element, max: Element)? {
        extremes(by: <)
    }
}
