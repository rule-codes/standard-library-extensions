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
