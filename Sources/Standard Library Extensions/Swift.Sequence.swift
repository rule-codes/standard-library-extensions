extension Swift.Sequence {

    @inlinable
    public func moving<Result: RangeReplaceableCollection & MutableCollection>(
        offsets: some Swift.Sequence<Result.Index>,
        to destination: Result.Index
    ) -> Result where Result.Element == Element, Result.Index == Int {
        var result = Result(self)
        result.move(offsets: offsets, to: destination)
        return result
    }
}
