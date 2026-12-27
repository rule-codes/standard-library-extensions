extension Swift.Sequence {

    @inlinable
    @_disfavoredOverload
    public func moving<Result: RangeReplaceableCollection & MutableCollection>(
        offsets: some Swift.Sequence<Result.Index>,
        to destination: Result.Index
    ) -> Result? where Result.Element == Element, Result.Index == Int, Result.Indices == Range<Int> {
        var result = Result(self)
        guard result.move(offsets: offsets, to: destination) != nil else { return nil }
        return result
    }
}

extension Swift.Sequence {

    @inlinable
    @_disfavoredOverload
    public func extremes<E: Swift.Error>(
        by areInIncreasingOrder: (Element, Element) throws(E) -> Bool
    ) throws(E) -> (min: Element, max: Element)? {
        var iterator = makeIterator()
        guard let head = iterator.next() else { return nil }
        var least = head
        var greatest = head
        if let second = iterator.next() {
            if try areInIncreasingOrder(second, head) {
                least = second
            } else {
                greatest = second
            }
        }
        while let one = iterator.next() {
            var lower = one
            var upper = one
            if let other = iterator.next() {
                if try areInIncreasingOrder(other, one) {
                    lower = other
                } else {
                    upper = other
                }
            }
            if try areInIncreasingOrder(lower, least) { least = lower }
            if try !areInIncreasingOrder(upper, greatest) { greatest = upper }
        }
        return (min: least, max: greatest)
    }

    @inlinable
    @_disfavoredOverload
    public func partitioned<E: Swift.Error>(
        where predicate: (Element) throws(E) -> Bool
    ) throws(E) -> (satisfying: [Element], failing: [Element]) {
        var satisfying: [Element] = []
        var failing: [Element] = []
        for element in self {
            if try predicate(element) {
                satisfying.append(element)
            } else {
                failing.append(element)
            }
        }
        return (satisfying: satisfying, failing: failing)
    }
}

extension Swift.Sequence {

    @inlinable
    @_disfavoredOverload
    public func dictionary<Key: Hashable & Sendable, E: Swift.Error>(
        keyedBy key: (Element) throws(E) -> Key
    ) throws(E) -> Swift.Result<[Key: Element], [Key: Element].Duplicate> {
        var result: [Key: Element] = [:]
        result.reserveCapacity(underestimatedCount)
        for element in self {
            let key = try key(element)
            guard result.updateValue(element, forKey: key) == nil else {
                return .failure([Key: Element].Duplicate(key: key))
            }
        }
        return .success(result)
    }

    @inlinable
    @_disfavoredOverload
    public func dictionary<Key: Hashable, E: Swift.Error>(
        keyedBy key: (Element) throws(E) -> Key,
        uniquing combine: (_ earlier: Element, _ later: Element) throws(E) -> Element
    ) throws(E) -> [Key: Element] {
        var result: [Key: Element] = [:]
        result.reserveCapacity(underestimatedCount)
        for element in self {
            let key = try key(element)
            let settled = if let earlier = result[key] { try combine(earlier, element) } else { element }
            result.updateValue(settled, forKey: key)
        }
        return result
    }

    @inlinable
    public func sorted(by first: [Element].Criterion, _ rest: [Element].Criterion...) -> [Element] {
        let criteria = [first] + rest
        return sorted { [Element].Criterion.precedes($0, $1, by: criteria) }
    }
}
