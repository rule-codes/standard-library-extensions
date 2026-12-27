extension Swift.MutableCollection where Self: RangeReplaceableCollection, Index == Int, Indices == Range<Int> {

    @inlinable
    @_disfavoredOverload
    public func moving(offsets: some Swift.Sequence<Index>, to destination: Index) -> Self? {
        var copy = self
        guard copy.move(offsets: offsets, to: destination) != nil else { return nil }
        return copy
    }
}
