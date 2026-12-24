extension Swift.Set {

    @inlinable
    public init(@Set.Builder _ builder: () -> Set<Element>) {
        self = builder()
    }
}

extension Swift.Set {

    @inlinable
    @_disfavoredOverload
    public func partition(
        where predicate: (Element) -> Bool
    ) -> (satisfying: Set<Element>, failing: Set<Element>) {
        let satisfying = filter(predicate)
        return (satisfying, subtracting(satisfying))
    }
}
