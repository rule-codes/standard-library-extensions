extension Swift.RangeReplaceableCollection where Self: BidirectionalCollection {

    @inlinable
    @_disfavoredOverload
    public mutating func trim<E: Swift.Error>(suffix predicate: (Element) throws(E) -> Bool) throws(E) {
        removeSubrange(try index(ofSuffix: predicate)...)
    }
}
