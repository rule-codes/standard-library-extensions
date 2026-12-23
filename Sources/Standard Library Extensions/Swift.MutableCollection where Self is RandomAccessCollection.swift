extension Swift.MutableCollection where Self: RandomAccessCollection {

    @inlinable
    public mutating func sort(by first: [Element].Criterion, _ rest: [Element].Criterion...) {
        let criteria = [first] + rest
        sort { [Element].Criterion.precedes($0, $1, by: criteria) }
    }
}
