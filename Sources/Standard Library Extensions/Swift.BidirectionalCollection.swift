extension Swift.BidirectionalCollection {

    @inlinable
    public func index(ofSuffix predicate: (Element) -> Bool) -> Index {
        var start = endIndex
        while start != startIndex {
            let previous = index(before: start)
            guard predicate(self[previous]) else { break }
            start = previous
        }
        return start
    }

    @inlinable
    public func suffix(while predicate: (Element) -> Bool) -> SubSequence {
        self[index(ofSuffix: predicate)...]
    }

    @inlinable
    public func trimming(suffix predicate: (Element) -> Bool) -> SubSequence {
        self[..<index(ofSuffix: predicate)]
    }

    @inlinable
    public func ends<Suffix: Swift.BidirectionalCollection>(
        with suffix: Suffix,
        by areEquivalent: (Element, Suffix.Element) -> Bool
    ) -> Bool {
        var own = endIndex
        var other = suffix.endIndex
        while other != suffix.startIndex {
            guard own != startIndex else { return false }
            formIndex(before: &own)
            suffix.formIndex(before: &other)
            guard areEquivalent(self[own], suffix[other]) else { return false }
        }
        return true
    }
}
