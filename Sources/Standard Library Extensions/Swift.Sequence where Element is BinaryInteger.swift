extension Swift.Sequence where Element: BinaryInteger {

    @inlinable
    @_disfavoredOverload
    public func mean() -> Element? {
        let elements = Array(self)
        guard !elements.isEmpty else { return nil }
        return elements.reduce(.zero, +) / Element(elements.count)
    }
}
