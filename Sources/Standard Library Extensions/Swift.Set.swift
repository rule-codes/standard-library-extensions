extension Swift.Set {

    @inlinable
    public init(@Set.Builder _ builder: () -> Set<Element>) {
        self = builder()
    }
}

extension Swift.Set {

    @inlinable
    public func partition(
        where predicate: (Element) -> Bool
    ) -> (satisfying: Set<Element>, failing: Set<Element>) {
        let satisfying = filter(predicate)
        return (satisfying, subtracting(satisfying))
    }

    @inlinable
    public var cartesian: Cartesian {
        Cartesian(base: self)
    }
}
