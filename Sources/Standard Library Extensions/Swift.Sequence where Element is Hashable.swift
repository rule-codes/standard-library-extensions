extension Swift.Sequence where Element: Hashable {

    @inlinable
    @_disfavoredOverload
    public func frequencies() -> [Element: Int] {
        reduce(into: [:]) { counts, element in
            counts[element, default: 0] += 1
        }
    }
}
