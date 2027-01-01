extension Swift.Collection where Element: Equatable {

    @inlinable
    public func range(of pattern: some Swift.Collection<Element>) -> Range<Index>? {
        var start = startIndex
        while start != endIndex {
            var end = start
            var next = pattern.startIndex
            while next != pattern.endIndex {
                guard end != endIndex else { return nil }
                guard self[end] == pattern[next] else { break }
                formIndex(after: &end)
                pattern.formIndex(after: &next)
            }
            if next == pattern.endIndex { return start..<end }
            formIndex(after: &start)
        }
        return pattern.isEmpty ? start..<start : nil
    }

    @inlinable
    public func suffixes(after separator: Element) -> [SubSequence] {
        var found: [SubSequence] = []
        var rest = self[...]
        while let place = rest.firstIndex(of: separator) {
            rest = rest[place...].dropFirst()
            found.append(rest)
        }
        return found
    }
}

#if hasFeature(Embedded)

    extension Swift.Collection where Element: Equatable {

        @inlinable
        @_disfavoredOverload
        public func contains(_ other: some Swift.Collection<Element>) -> Bool { range(of: other) != nil }

        // SOURCE: Swift standard library, Collection.split(separator:maxSplits:omittingEmptySubsequences:)
        @inlinable
        @_disfavoredOverload
        public func split(
            separator: some Swift.Collection<Element>,
            maxSplits: Int = .max,
            omittingEmptySubsequences: Bool = true
        ) -> [SubSequence] {
            guard !isEmpty else { return omittingEmptySubsequences ? [] : [self[...]] }
            var result: [SubSequence] = []
            var start = startIndex
            var rest = self[...]
            while result.count < maxSplits, let match = rest.range(of: separator) {
                if start != match.lowerBound || !omittingEmptySubsequences { result.append(self[start..<match.lowerBound]) }
                start = match.upperBound
                if separator.isEmpty {
                    guard start != endIndex else { break }
                    rest = self[index(after: start)...]
                } else {
                    rest = self[start...]
                }
            }
            if start != endIndex || !omittingEmptySubsequences { result.append(self[start...]) }
            return result
        }
    }

#endif
