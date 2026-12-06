extension Swift.BidirectionalCollection where Element: Hashable {

    @inlinable
    public func trimming(_ elementsToTrim: Set<Element>) -> SubSequence {
        trimming { elementsToTrim.contains($0) }
    }
}
