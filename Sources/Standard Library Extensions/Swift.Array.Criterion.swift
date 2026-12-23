extension Swift.Array {
    @frozen public struct Criterion {
        @usableFromInline let precedes: (Element, Element) -> Bool?

        @inlinable
        init(precedes: @escaping (Element, Element) -> Bool?) {
            self.precedes = precedes
        }
    }
}

extension Swift.Array.Criterion {

    @inlinable
    public static func ascending(_ key: @escaping (Element) -> some Comparable) -> Self {
        Self { left, right in
            let (first, second) = (key(left), key(right))
            if first < second { return true }
            return second < first ? false : nil
        }
    }

    @inlinable
    public static func descending(_ key: @escaping (Element) -> some Comparable) -> Self {
        Self { left, right in
            let (first, second) = (key(left), key(right))
            if second < first { return true }
            return first < second ? false : nil
        }
    }

    @inlinable
    static func precedes(_ left: Element, _ right: Element, by criteria: [Self]) -> Bool {
        for criterion in criteria {
            if let precedes = criterion.precedes(left, right) { return precedes }
        }
        return false
    }
}
