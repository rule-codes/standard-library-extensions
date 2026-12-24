extension Swift.Sequence where Element: Numeric {

    @inlinable
    @_disfavoredOverload
    public func product() -> Element {
        reduce(1, *)
    }
}
