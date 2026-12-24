extension Swift.Collection {
    public func indexed() -> [(index: Index, element: Element)] {
        zip(indices, self).map { (index: $0, element: $1) }
    }
}

extension Swift.Sequence {
    public func keyed<Key: Hashable>(by key: (Element) throws -> Key) rethrows -> [Key: Element] {
        try Dictionary(map { (try key($0), $0) }, uniquingKeysWith: { _, last in last })
    }
}

extension Swift.Sequence {
    public func partitioned(
        by predicate: (Element) throws -> Bool
    ) rethrows -> (falseElements: [Element], trueElements: [Element]) {
        (try filter { try !predicate($0) }, try filter(predicate))
    }
}

extension Swift.BidirectionalCollection where Self: RangeReplaceableCollection {
    @_disfavoredOverload
    public mutating func trim(while predicate: (Element) throws -> Bool) rethrows {
        while let last, try predicate(last) { removeLast() }
        while let first, try predicate(first) { removeFirst() }
    }
}
