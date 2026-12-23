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

extension Swift.Sequence {

    @inlinable
    public func min(
        count: Int,
        by areInIncreasingOrder: (Element, Element) -> Bool
    ) -> [Element] {
        first(
            count,
            admits: areInIncreasingOrder,
            precedes: { left, right in
                areInIncreasingOrder(left.element, right.element)
                    || (!areInIncreasingOrder(right.element, left.element) && left.offset < right.offset)
            }
        )
    }

    @inlinable
    public func max(
        count: Int,
        by areInIncreasingOrder: (Element, Element) -> Bool
    ) -> [Element] {
        first(
            count,
            admits: { candidate, threshold in !areInIncreasingOrder(candidate, threshold) },
            precedes: { left, right in
                areInIncreasingOrder(right.element, left.element)
                    || (!areInIncreasingOrder(left.element, right.element) && left.offset > right.offset)
            }
        ).reversed()
    }

    @inlinable
    public func extremes(
        by areInIncreasingOrder: (Element, Element) -> Bool
    ) -> (min: Element, max: Element)? {
        var iterator = makeIterator()
        guard let head = iterator.next() else { return nil }
        var least = head
        var greatest = head
        while let one = iterator.next() {
            var lower = one
            var upper = one
            if let other = iterator.next() {
                if areInIncreasingOrder(other, one) {
                    lower = other
                } else {
                    upper = other
                }
            }
            if areInIncreasingOrder(lower, least) { least = lower }
            if !areInIncreasingOrder(upper, greatest) { greatest = upper }
        }
        return (min: least, max: greatest)
    }

    @inlinable
    public func partitioned(
        where predicate: (Element) -> Bool
    ) -> (satisfying: [Element], failing: [Element]) {
        var satisfying: [Element] = []
        var failing: [Element] = []
        for element in self {
            if predicate(element) {
                satisfying.append(element)
            } else {
                failing.append(element)
            }
        }
        return (satisfying: satisfying, failing: failing)
    }

    @usableFromInline
    func first(
        _ count: Int,
        admits: (_ candidate: Element, _ threshold: Element) -> Bool,
        precedes: ((offset: Int, element: Element), (offset: Int, element: Element)) -> Bool
    ) -> [Element] {
        precondition(count >= 0)
        guard count > 0 else { return [] }
        var kept: [(offset: Int, element: Element)] = []
        var threshold: Element?
        let capacity = count > Int.max / 2 ? Int.max : count * 2
        kept.reserveCapacity(Swift.min(capacity, underestimatedCount))
        for (offset, element) in enumerated() {
            if let threshold, !admits(element, threshold) { continue }
            kept.append((offset: offset, element: element))
            if kept.count == capacity {
                kept.sort(by: precedes)
                kept.removeLast(kept.count - count)
                threshold = kept.last?.element
            }
        }
        kept.sort(by: precedes)
        return kept.prefix(count).map { $0.element }
    }
}

extension Swift.Sequence {

    @inlinable
    public func keyed<Key: Hashable & Sendable>(
        by key: (Element) -> Key
    ) throws([Key: Element].Duplicate) -> [Key: Element] {
        var result: [Key: Element] = [:]
        result.reserveCapacity(underestimatedCount)
        for element in self {
            let key = key(element)
            guard result.updateValue(element, forKey: key) == nil else {
                throw [Key: Element].Duplicate(key: key)
            }
        }
        return result
    }

    @inlinable
    public func keyed<Key: Hashable>(
        by key: (Element) -> Key,
        uniquing combine: (_ earlier: Element, _ later: Element) -> Element
    ) -> [Key: Element] {
        var result: [Key: Element] = [:]
        result.reserveCapacity(underestimatedCount)
        for element in self {
            let key = key(element)
            let settled = result[key].map { combine($0, element) } ?? element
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
