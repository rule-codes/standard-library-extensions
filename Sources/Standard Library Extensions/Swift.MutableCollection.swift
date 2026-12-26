extension Swift.MutableCollection {

    @inlinable
    @discardableResult
    @_disfavoredOverload
    public mutating func rotate(to newStart: Index) -> Index {
        rotate(in: startIndex..<endIndex, to: newStart)
    }

    @inlinable
    @discardableResult
    @_disfavoredOverload
    public mutating func rotate(in subrange: Range<Index>, to newStart: Index) -> Index {
        precondition(subrange.lowerBound >= startIndex && subrange.upperBound <= endIndex)
        precondition(newStart >= subrange.lowerBound && newStart <= subrange.upperBound)
        if newStart == subrange.upperBound { return subrange.lowerBound }
        if newStart == subrange.lowerBound { return subrange.upperBound }
        var write = subrange.lowerBound
        var middle = newStart
        var result: Index?
        while write != middle && middle != subrange.upperBound {
            var read = middle
            var next = write
            while read != subrange.upperBound {
                if write == next { next = read }
                swapAt(write, read)
                formIndex(after: &write)
                formIndex(after: &read)
            }
            if result == nil { result = write }
            middle = next
        }
        if let result { return result }
        return middle == subrange.upperBound ? subrange.lowerBound : subrange.upperBound
    }

    @inlinable
    @_disfavoredOverload
    public mutating func partition<E: Swift.Error>(
        in subrange: Range<Index>,
        where predicate: (Element) throws(E) -> Bool
    ) throws(E) -> Index {
        precondition(subrange.lowerBound >= startIndex && subrange.upperBound <= endIndex)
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
        try separate(in: startIndex..<endIndex, where: predicate)
    }

    @inlinable
    @discardableResult
    @_disfavoredOverload
    public mutating func separate<E: Swift.Error>(
        in subrange: Range<Index>,
        where predicate: (Element) throws(E) -> Bool
    ) throws(E) -> Index {
        precondition(subrange.lowerBound >= startIndex && subrange.upperBound <= endIndex)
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
        return rotate(in: left..<right, to: middle)
    }
}
