extension Swift.RangeReplaceableCollection where Self: BidirectionalCollection {

    @inlinable
    public mutating func trim(suffix predicate: (Element) -> Bool) {
        removeSubrange(index(ofSuffix: predicate)...)
    }
}
