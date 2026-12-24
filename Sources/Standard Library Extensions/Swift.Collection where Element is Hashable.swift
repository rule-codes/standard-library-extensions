extension Swift.Collection where Element: Hashable {

    @inlinable
    @_disfavoredOverload
    public func trimming(_ elementsToTrim: Set<Element>) -> SubSequence {
        trimming { elementsToTrim.contains($0) }
    }
}
