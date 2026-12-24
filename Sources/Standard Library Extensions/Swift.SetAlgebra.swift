extension Swift.SetAlgebra {

    @inlinable
    @_disfavoredOverload
    public mutating func toggle(_ member: Element) {
        if remove(member) == nil { insert(member) }
    }

    @inlinable
    @_disfavoredOverload
    public static func replacing(_ set: Self, _ member: Element, with replacement: Element) -> Self {
        var result = set
        result.replace(member, with: replacement)
        return result
    }

    @inlinable
    @_disfavoredOverload
    public mutating func replace(_ member: Element, with replacement: Element) {
        if remove(member) != nil { insert(replacement) }
    }
}
