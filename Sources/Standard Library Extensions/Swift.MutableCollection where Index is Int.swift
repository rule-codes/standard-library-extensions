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

    @inlinable
    mutating func sort(
        stablyIn range: Range<Int>,
        by areInIncreasingOrder: (Element, Element) -> Bool
    ) {
        guard range.count > 16 else {
            for next in range.dropFirst() {
                var current = next
                while current > range.lowerBound && areInIncreasingOrder(self[current], self[current - 1]) {
                    swapAt(current, current - 1)
                    current -= 1
                }
            }
            return
        }
        let middle = range.lowerBound + range.count / 2
        sort(stablyIn: range.lowerBound..<middle, by: areInIncreasingOrder)
        sort(stablyIn: middle..<range.upperBound, by: areInIncreasingOrder)
        merge(range, at: middle, by: areInIncreasingOrder)
    }

    @inlinable
    mutating func merge(
        _ range: Range<Int>,
        at middle: Int,
        by areInIncreasingOrder: (Element, Element) -> Bool
    ) {
        guard range.lowerBound < middle && middle < range.upperBound else { return }
        guard areInIncreasingOrder(self[middle], self[middle - 1]) else { return }
        guard range.count > 2 else { return swapAt(range.lowerBound, middle) }
        let left: Int
        let right: Int
        if middle - range.lowerBound > range.upperBound - middle {
            left = range.lowerBound + (middle - range.lowerBound) / 2
            let pivot = self[left]
            right = boundary(of: middle..<range.upperBound) { !areInIncreasingOrder($0, pivot) }
        } else {
            right = middle + (range.upperBound - middle) / 2
            let pivot = self[right]
            left = boundary(of: range.lowerBound..<middle) { areInIncreasingOrder(pivot, $0) }
        }
        let joint = rotate(in: left..<right, to: middle)
        merge(range.lowerBound..<joint, at: left, by: areInIncreasingOrder)
        merge(joint..<range.upperBound, at: right, by: areInIncreasingOrder)
    }

    @inlinable
    func boundary(of range: Range<Int>, where predicate: (Element) -> Bool) -> Int {
        var low = range.lowerBound
        var high = range.upperBound
        while low < high {
            let middle = low + (high - low) / 2
            if predicate(self[middle]) {
                high = middle
            } else {
                low = middle + 1
            }
        }
        return low
    }
}
