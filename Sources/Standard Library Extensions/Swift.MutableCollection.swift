extension Swift.MutableCollection {

    @inlinable
    @_disfavoredOverload
    public mutating func rotate(to newStart: Index) -> Index? {
        rotate(in: startIndex..<endIndex, to: newStart)
    }

    @inlinable
    @_disfavoredOverload
    public mutating func rotate(in subrange: Range<Index>, to newStart: Index) -> Index? {
        guard subrange.lowerBound >= startIndex, subrange.upperBound <= endIndex,
            newStart >= subrange.lowerBound, newStart <= subrange.upperBound
        else { return nil }
        return rotate(from: subrange.lowerBound, through: newStart, until: subrange.upperBound)
    }

    @inlinable
    mutating func rotate(from start: Index, through newStart: Index, until end: Index) -> Index {
        if newStart == end { return start }
        if newStart == start { return end }
        var write = start
        var middle = newStart
        exchange(&write, &middle, until: end)
        let result = write
        while write != middle && middle != end {
            exchange(&write, &middle, until: end)
        }
        return result
    }

    @inlinable
    mutating func exchange(_ write: inout Index, _ middle: inout Index, until end: Index) {
        var read = middle
        var next = write
        while read != end {
            if write == next { next = read }
            swapAt(write, read)
            formIndex(after: &write)
            formIndex(after: &read)
        }
        middle = next
    }

    @inlinable
    @_disfavoredOverload
    public mutating func partition<E: Swift.Error>(
        in subrange: Range<Index>,
        where predicate: (Element) throws(E) -> Bool
    ) throws(E) -> Index? {
        guard subrange.lowerBound >= startIndex, subrange.upperBound <= endIndex else { return nil }
        var boundary = subrange.lowerBound
        var current = subrange.lowerBound
        while current != subrange.upperBound {
            if try !predicate(self[current]) {
                swapAt(boundary, current)
                formIndex(after: &boundary)
            }
            formIndex(after: &current)
        }
        return boundary
    }

    @inlinable
    @discardableResult
    @_disfavoredOverload
    public mutating func separate<E: Swift.Error>(where predicate: (Element) throws(E) -> Bool) throws(E) -> Index {
        try separate(from: startIndex, count: count, where: predicate)
    }

    @inlinable
    @_disfavoredOverload
    public mutating func separate<E: Swift.Error>(
        in subrange: Range<Index>,
        where predicate: (Element) throws(E) -> Bool
    ) throws(E) -> Index? {
        guard subrange.lowerBound >= startIndex, subrange.upperBound <= endIndex else { return nil }
        let count = distance(from: subrange.lowerBound, to: subrange.upperBound)
        return try separate(from: subrange.lowerBound, count: count, where: predicate)
    }

    @inlinable
    mutating func separate<E: Swift.Error>(
        from start: Index,
        count: Int,
        where predicate: (Element) throws(E) -> Bool
    ) throws(E) -> Index {
        guard count > 0 else { return start }
        guard count > 1 else { return try predicate(self[start]) ? start : index(after: start) }
        let half = count / 2
        let middle = index(start, offsetBy: half)
        let left = try separate(from: start, count: half, where: predicate)
        let right = try separate(from: middle, count: count - half, where: predicate)
        return rotate(from: left, through: middle, until: right)
    }
}
