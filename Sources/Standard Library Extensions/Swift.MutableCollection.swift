extension Swift.MutableCollection {

    @inlinable
    @discardableResult
    public mutating func rotate(to newStart: Index) -> Index {
        rotate(in: startIndex..<endIndex, to: newStart)
    }

    @inlinable
    @discardableResult
    public mutating func rotate(in subrange: Range<Index>, to newStart: Index) -> Index {
        precondition(subrange.lowerBound >= startIndex && subrange.upperBound <= endIndex)
        precondition(newStart >= subrange.lowerBound && newStart <= subrange.upperBound)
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
    public mutating func partition(
        in subrange: Range<Index>,
        where predicate: (Element) -> Bool
    ) -> Index {
        precondition(subrange.lowerBound >= startIndex && subrange.upperBound <= endIndex)
        var boundary = subrange.lowerBound
        var current = subrange.lowerBound
        while current != subrange.upperBound {
            if !predicate(self[current]) {
                swapAt(boundary, current)
                formIndex(after: &boundary)
            }
            formIndex(after: &current)
        }
        return boundary
    }

    @inlinable
    @discardableResult
    public mutating func separate(where predicate: (Element) -> Bool) -> Index {
        separate(in: startIndex..<endIndex, where: predicate)
    }

    @inlinable
    @discardableResult
    public mutating func separate(
        in subrange: Range<Index>,
        where predicate: (Element) -> Bool
    ) -> Index {
        precondition(subrange.lowerBound >= startIndex && subrange.upperBound <= endIndex)
        var satisfying: [Element] = []
        var write = subrange.lowerBound
        var read = subrange.lowerBound
        while read != subrange.upperBound {
            let element = self[read]
            if predicate(element) {
                satisfying.append(element)
            } else {
                self[write] = element
                formIndex(after: &write)
            }
            formIndex(after: &read)
        }
        let boundary: Index = write
        for element in satisfying {
            self[write] = element
            formIndex(after: &write)
        }
        return boundary
    }
}
