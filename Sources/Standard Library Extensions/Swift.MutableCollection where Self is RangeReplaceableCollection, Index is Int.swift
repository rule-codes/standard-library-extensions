extension Swift.MutableCollection where Self: RangeReplaceableCollection, Index == Int {

    @inlinable
    public func moving(offsets: some Swift.Sequence<Index>, to destination: Index) -> Self {
        var copy = self
        copy.move(offsets: offsets, to: destination)
        return copy
    }
}
