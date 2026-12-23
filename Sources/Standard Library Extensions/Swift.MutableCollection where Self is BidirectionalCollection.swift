extension Swift.MutableCollection where Self: BidirectionalCollection {

    @inlinable
    public mutating func reverse(in subrange: Range<Index>) {
        precondition(subrange.lowerBound >= startIndex && subrange.upperBound <= endIndex)
        self[subrange].reverse()
    }
}
