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
}
