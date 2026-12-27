extension Swift.Sequence where Element: FixedWidthInteger {

    @inlinable
    @_disfavoredOverload
    public func sum() -> Element? {
        var total: Element = 0
        for element in self {
            let (next, isTooLarge) = total.addingReportingOverflow(element)
            guard !isTooLarge else { return nil }
            total = next
        }
        return total
    }

    @inlinable
    @_disfavoredOverload
    public func product() -> Element? {
        var total: Element = 1
        for element in self {
            let (next, isTooLarge) = total.multipliedReportingOverflow(by: element)
            guard !isTooLarge else { return nil }
            total = next
        }
        return total
    }

    @inlinable
    @_disfavoredOverload
    public func mean() -> Element? {
        let elements = Array(self)
        guard !elements.isEmpty else { return nil }
        let count = elements.count
        let divisor = Element(exactly: count)
        if let divisor, let total = elements.sum() { return total / divisor }
        var whole: Element = 0
        var rest = 0
        for element in elements {
            let part = divisor.map { element.quotientAndRemainder(dividingBy: $0) } ?? (quotient: 0, remainder: element)
            whole &+= part.quotient
            rest &+= Int(truncatingIfNeeded: part.remainder)
            if rest >= count {
                rest &-= count
                whole &+= 1
            } else if rest <= 0 &- count {
                rest &+= count
                whole &-= 1
            }
        }
        if whole > 0, rest < 0 { return whole &- 1 }
        if whole < 0, rest > 0 { return whole &+ 1 }
        return whole
    }
}
