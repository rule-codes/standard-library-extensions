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
        first(count, ofLeast: true, by: areInIncreasingOrder)
    }

    @inlinable
    public func max(
        count: Int,
        by areInIncreasingOrder: (Element, Element) -> Bool
    ) -> [Element] {
        first(count, ofLeast: false, by: areInIncreasingOrder)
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

    @inlinable
    func first(
        _ count: Int,
        ofLeast least: Bool,
        by areInIncreasingOrder: (Element, Element) -> Bool
    ) -> [Element] {
        precondition(count >= 0)
        guard count > 0 else { return [] }
        var kept: [Element] = []
        var threshold: Element?
        let capacity = count > Int.max / 2 ? Int.max : count * 2
        kept.reserveCapacity(Swift.min(capacity, underestimatedCount))
        func trim() {
            kept.sort(stablyIn: kept.startIndex..<kept.endIndex, by: areInIncreasingOrder)
            guard kept.count > count else { return }
            if least {
                kept.removeLast(kept.count - count)
            } else {
                kept.removeFirst(kept.count - count)
            }
        }
        for element in self {
            if let threshold {
                let admitted =
                    least
                    ? areInIncreasingOrder(element, threshold)
                    : !areInIncreasingOrder(element, threshold)
                guard admitted else { continue }
            }
            kept.append(element)
            if kept.count == capacity {
                trim()
                threshold = least ? kept.last : kept.first
            }
        }
        trim()
        return kept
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
