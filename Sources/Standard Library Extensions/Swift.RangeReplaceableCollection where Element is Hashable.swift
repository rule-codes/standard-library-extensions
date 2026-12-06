extension Swift.RangeReplaceableCollection where Element: Hashable {

    @inlinable
    public func uniqued() -> Self {
        var seen: Set<Element> = []
        return filter { seen.insert($0).inserted }
    }
}
