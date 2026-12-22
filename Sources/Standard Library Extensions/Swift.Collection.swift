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
    public func forEach<Failure: Swift.Error>(
        maximum count: Int,
        _ body: (SubSequence) throws(Failure) -> Void
    ) throws(Failure) {
        let step = Swift.max(1, count)
        var start = startIndex
        while start != endIndex {
            let end = index(start, offsetBy: step, limitedBy: endIndex) ?? endIndex
            try body(self[start..<end])
            start = end
        }
    }

    @inlinable
    public func split(at index: Index) -> (SubSequence, SubSequence) {
        (self[startIndex..<index], self[index..<endIndex])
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
