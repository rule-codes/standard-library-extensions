extension Swift.Comparable {

    @inlinable
    @_disfavoredOverload
    public func clamped(to range: ClosedRange<Self>) -> Self {
        min(max(self, range.lowerBound), range.upperBound)
    }

    @inlinable
    public func precedes<Refusal: Swift.Error>(
        _ end: Self,
        else refusal: (Self, Self) -> Refusal
    ) throws(Refusal) -> Bool {
        if end < self { throw refusal(self, end) }
        return self < end
    }
}
