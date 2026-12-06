extension Swift.RangeReplaceableCollection {

    @inlinable
    public func prepending(_ element: Element) -> Self {
        var result = self
        result.insert(element, at: startIndex)
        return result
    }
}
