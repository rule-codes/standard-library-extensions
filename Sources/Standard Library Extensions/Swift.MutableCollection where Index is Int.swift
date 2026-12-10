extension Swift.MutableCollection where Index == Int {

    @inlinable
    public mutating func move(offsets: some Swift.Sequence<Index>, to destination: Index) {
        precondition(destination >= startIndex && destination <= endIndex)
        let count = self.count
        withUnsafeTemporaryAllocation(of: Bool.self, capacity: count) { marked in
            unsafe marked.initialize(repeating: false)
            for offset in offsets {
                precondition(indices.contains(offset))
                unsafe marked[offset - startIndex] = true
            }
            withUnsafeTemporaryAllocation(of: Element.self, capacity: count) { moved in
                var written = 0
                func take(_ range: Range<Index>, marked keep: Bool) {
                    for index in range where unsafe marked[index - startIndex] == keep {
                        unsafe moved.initializeElement(at: written, to: self[index])
                        written += 1
                    }
                }
                take(startIndex..<destination, marked: false)
                take(startIndex..<endIndex, marked: true)
                take(destination..<endIndex, marked: false)
                for offset in 0..<written {
                    self[startIndex + offset] = unsafe moved.moveElement(from: offset)
                }
            }
        }
    }
}
