extension Swift.MutableCollection where Index == Int, Indices == Range<Int> {

    @inlinable
    @_disfavoredOverload
    public mutating func move(offsets: some Swift.Sequence<Index>, to destination: Index) -> Range<Index>? {
        guard destination >= startIndex, destination <= endIndex else { return nil }
        let count = self.count
        return withUnsafeTemporaryAllocation(of: Bool.self, capacity: count) { marked in
            unsafe marked.initialize(repeating: false)
            for offset in offsets {
                guard offset >= startIndex, offset < endIndex else { return nil }
                unsafe marked[offset - startIndex] = true
            }
            return withUnsafeTemporaryAllocation(of: Element.self, capacity: count) { moved in
                var written = startIndex
                func take(_ range: Range<Index>, marked keep: Bool) {
                    for index in range where unsafe marked[index - startIndex] == keep {
                        unsafe moved.initializeElement(at: written - startIndex, to: self[index])
                        written += 1
                    }
                }
                take(startIndex..<destination, marked: false)
                let lower = written
                take(indices, marked: true)
                let upper = written
                take(destination..<endIndex, marked: false)
                for index in indices {
                    self[index] = unsafe moved.moveElement(from: index - startIndex)
                }
                return lower..<upper
            }
        }
    }

    @inlinable
    @_disfavoredOverload
    public mutating func sort<E: Swift.Error>(
        stably areInIncreasingOrder: (Element, Element) throws(E) -> Bool
    ) throws(E) {
        try sort(stablyIn: indices, by: areInIncreasingOrder)
    }

    @inlinable
    mutating func sort<E: Swift.Error>(
        stablyIn range: Range<Int>,
        by areInIncreasingOrder: (Element, Element) throws(E) -> Bool
    ) throws(E) {
        guard range.count > 16 else {
            for next in range.dropFirst() {
                var current = next
                while current > range.lowerBound, try areInIncreasingOrder(self[current], self[current - 1]) {
                    swapAt(current, current - 1)
                    current -= 1
                }
            }
            return
        }
        let middle = range.lowerBound + range.count / 2
        try sort(stablyIn: range.lowerBound..<middle, by: areInIncreasingOrder)
        try sort(stablyIn: middle..<range.upperBound, by: areInIncreasingOrder)
        try merge(range, at: middle, by: areInIncreasingOrder)
    }

    @inlinable
    mutating func merge<E: Swift.Error>(
        _ range: Range<Int>,
        at middle: Int,
        by areInIncreasingOrder: (Element, Element) throws(E) -> Bool
    ) throws(E) {
        guard range.lowerBound < middle && middle < range.upperBound else { return }
        guard try areInIncreasingOrder(self[middle], self[middle - 1]) else { return }
        guard range.count > 2 else { return swapAt(range.lowerBound, middle) }
        let left: Int
        let right: Int
        if middle - range.lowerBound > range.upperBound - middle {
            left = range.lowerBound + (middle - range.lowerBound) / 2
            let pivot = self[left]
            right = try boundary(of: middle..<range.upperBound) { element throws(E) in try !areInIncreasingOrder(element, pivot) }
        } else {
            right = middle + (range.upperBound - middle) / 2
            let pivot = self[right]
            left = try boundary(of: range.lowerBound..<middle) { element throws(E) in try areInIncreasingOrder(pivot, element) }
        }
        let joint = rotate(from: left, through: middle, until: right)
        try merge(range.lowerBound..<joint, at: left, by: areInIncreasingOrder)
        try merge(joint..<range.upperBound, at: right, by: areInIncreasingOrder)
    }

    @inlinable
    func boundary<E: Swift.Error>(of range: Range<Int>, where predicate: (Element) throws(E) -> Bool) throws(E) -> Int {
        var low = range.lowerBound
        var high = range.upperBound
        while low < high {
            let middle = low + (high - low) / 2
            if try predicate(self[middle]) {
                high = middle
            } else {
                low = middle + 1
            }
        }
        return low
    }
}
