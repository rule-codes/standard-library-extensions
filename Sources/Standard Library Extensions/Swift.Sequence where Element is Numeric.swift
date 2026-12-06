extension Swift.Sequence where Element: Numeric {

    @inlinable
    public func product() -> Element {
        reduce(1, *)
    }
}
