extension Swift.Sequence where Element: BinaryFloatingPoint {

    @inlinable
    @_disfavoredOverload
    public func mean() -> Element? {
        var sum: Element = 0
        var count: Element = 0

        for element in self {
            sum += element
            count += 1
        }

        guard count > 0 else { return nil }
        return sum / count
    }
}
