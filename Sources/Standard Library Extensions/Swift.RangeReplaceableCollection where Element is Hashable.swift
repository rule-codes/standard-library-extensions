extension Swift.RangeReplaceableCollection where Element: Hashable {

    /// The elements in order, each the first time it appears. The elements kept and a table of them are held in
    /// temporary storage, on the stack where they fit, so the one collection made is the result.
    @inlinable
    public func uniqued() -> Self {
        let count = self.count
        var slots = 2
        while slots < count * 2 { slots <<= 1 }
        return withUnsafeTemporaryAllocation(of: Int.self, capacity: slots) { table in
            unsafe table.initialize(repeating: -1)
            return withUnsafeTemporaryAllocation(of: Element.self, capacity: Swift.max(count, 1)) { kept in
                var unique = 0
                defer { unsafe _ = kept.prefix(unique).deinitialize() }
                for element in self {
                    var slot = element.hashValue & (slots - 1)
                    var seen = false
                    while case let index = unsafe table[slot], index >= 0 {
                        if unsafe kept[index] == element {
                            seen = true
                            break
                        }
                        slot = (slot + 1) & (slots - 1)
                    }
                    guard !seen else { continue }
                    unsafe kept.initializeElement(at: unique, to: element)
                    unsafe table[slot] = unique
                    unique += 1
                }
                return unsafe Self(kept.prefix(unique))
            }
        }
    }
}
