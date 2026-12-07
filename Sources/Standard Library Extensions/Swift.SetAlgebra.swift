extension Swift.SetAlgebra {

    @inlinable
    public static func toggling(_ set: Self, _ member: Element) -> Self {
        var result = set
        result.toggle(member)
        return result
    }

    /// Takes `member` out where it is in the set, and puts it in where it is not, in place.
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

    /// Puts `replacement` in place of `member` where `member` is in the set, in place.
    @inlinable
    public mutating func replace(_ member: Element, with replacement: Element) {
        if remove(member) != nil { insert(replacement) }
    }
}
