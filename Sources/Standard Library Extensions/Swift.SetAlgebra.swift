extension Swift.SetAlgebra {

    @inlinable
    public mutating func toggle(_ member: Element) {
        if remove(member) == nil { insert(member) }
    }

    @inlinable
    public static func replacing(_ set: Self, _ member: Element, with replacement: Element) -> Self {
        var result = set
        result.replace(member, with: replacement)
        return result
    }

    @inlinable
    public mutating func replace(_ member: Element, with replacement: Element) {
        if remove(member) != nil { insert(replacement) }
    }
}
