extension Swift.Sequence where Element: Hashable {

    @inlinable
    public func frequencies() -> [Element: Int] {
        reduce(into: [:]) { counts, element in
            counts[element, default: 0] += 1
        }
    }
}
