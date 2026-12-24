extension Swift.Sequence where Element: AdditiveArithmetic {

    @inlinable
    @_disfavoredOverload
    public func sum() -> Element {
        reduce(.zero, +)
    }
}
