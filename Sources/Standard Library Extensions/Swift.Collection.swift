extension Swift.Collection {

    @inlinable
    public func element(at index: Index) -> Element? {
        indices.contains(index) ? self[index] : nil
    }

    @inlinable
    public func elements(in range: Range<Index>) -> SubSequence? {
        guard range.lowerBound >= startIndex,
            range.upperBound <= endIndex,
            range.lowerBound <= range.upperBound
        else { return nil }
        return self[range]
    }

    @inlinable
    public func split(at index: Index) -> (SubSequence, SubSequence) {
        (self[startIndex..<index], self[index..<endIndex])
    }

    @inlinable
    public func index(partitioning predicate: (Element) -> Bool) -> Index {
        var low = startIndex
        var length = distance(from: startIndex, to: endIndex)
        while length > 0 {
            let half = length / 2
            let middle = index(low, offsetBy: half)
            if predicate(self[middle]) {
                length = half
            } else {
                low = index(after: middle)
                length -= half + 1
            }
        }
        return low
    }

    @inlinable
    @unsafe
    public func withContiguousStorageIfAvailable<T, E: Swift.Error>(
        body: (UnsafeBufferPointer<Element>) throws(E) -> T
    ) throws(E) -> T? {
        var result: Swift.Result<T, E>?
        _ = self.withContiguousStorageIfAvailable { buffer in
            do throws(E) {
                result = .success(try unsafe body(buffer))
            } catch {
                result = .failure(error)
            }
        }
        guard let result else { return nil }
        return try result.get()
    }
}

extension Swift.Collection {

    @inlinable
    public func trimming(where predicate: (Element) -> Bool) -> SubSequence {
        var start = startIndex
        var end = startIndex
        var foundStart = false
        var current = startIndex

        while current < endIndex {
            if !predicate(self[current]) {
                if !foundStart {
                    start = current
                    foundStart = true
                }
                end = index(after: current)
            }
            current = index(after: current)
        }

        guard foundStart else {
            return self[startIndex..<startIndex]
        }
        return self[start..<end]
    }
}

extension Swift.Collection {

    @inlinable
    public func index(afterPrefix predicate: (Element) -> Bool) -> Index {
        var end = startIndex
        while end != endIndex, predicate(self[end]) {
            formIndex(after: &end)
        }
        return end
    }

    @inlinable
    public func indexed() -> LazyMapSequence<Indices, (index: Index, element: Element)> {
        indices.lazy.map { (index: $0, element: self[$0]) }
    }
}
