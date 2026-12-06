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
        var satisfying = Set<Element>()
        var failing = Set<Element>()

        for element in self {
            if predicate(element) {
                satisfying.insert(element)
            } else {
                failing.insert(element)
            }
        }

        return (satisfying, failing)
    }

    @inlinable
    public var cartesian: Cartesian {
        Cartesian(base: self)
    }
}
