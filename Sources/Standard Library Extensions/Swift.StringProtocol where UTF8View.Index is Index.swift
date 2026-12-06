extension Swift.StringProtocol where UTF8View.Index == Index {

    @inlinable
    public func range(of string: some StringProtocol) -> Range<Index>? {
        guard !string.isEmpty else { return startIndex..<startIndex }

        let needle = string.utf8
        let needleCount = needle.count
        let haystackCount = utf8.count
        guard needleCount <= haystackCount else { return nil }

        let lastStart = utf8.index(utf8.startIndex, offsetBy: haystackCount - needleCount)
        var start = utf8.startIndex

        while start <= lastStart {
            var h = start
            var n = needle.startIndex
            while n < needle.endIndex, utf8[h] == needle[n] {
                h = utf8.index(after: h)
                n = needle.index(after: n)
            }
            if n == needle.endIndex {
                return start..<h
            }
            start = utf8.index(after: start)
        }

        return nil
    }
}
