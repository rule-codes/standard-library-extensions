extension Swift.BidirectionalCollection {

    @inlinable
    @_disfavoredOverload
    public func index<E: Swift.Error>(ofSuffix predicate: (Element) throws(E) -> Bool) throws(E) -> Index {
        var start = endIndex
        while start != startIndex {
            let previous = index(before: start)
            guard try predicate(self[previous]) else { break }
            start = previous
        }
        return start
    }

    @inlinable
    @_disfavoredOverload
    public func suffix<E: Swift.Error>(while predicate: (Element) throws(E) -> Bool) throws(E) -> SubSequence {
        self[try index(ofSuffix: predicate)...]
    }

    @inlinable
    @_disfavoredOverload
    public func trimming<E: Swift.Error>(suffix predicate: (Element) throws(E) -> Bool) throws(E) -> SubSequence {
        self[..<(try index(ofSuffix: predicate))]
    }

    @inlinable
    @_disfavoredOverload
    public func ends<Suffix: Swift.BidirectionalCollection, E: Swift.Error>(
        with suffix: Suffix,
        by areEquivalent: (Element, Suffix.Element) throws(E) -> Bool
    ) throws(E) -> Bool {
        var own = endIndex
        var other = suffix.endIndex
        while other != suffix.startIndex {
            guard own != startIndex else { return false }
            formIndex(before: &own)
            suffix.formIndex(before: &other)
            guard try areEquivalent(self[own], suffix[other]) else { return false }
        }
        return true
    }
}
