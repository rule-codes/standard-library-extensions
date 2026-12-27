extension Swift.Range {

    @inlinable
    public init(from lower: Bound, upTo upper: Bound) {
        self = lower < upper ? lower..<upper : lower..<lower
    }
}
