extension Swift.Collection where Element: Equatable {

    @inlinable
    public func distance(levenshtein other: some Swift.Collection<Element>) -> Int {
        let target = Swift.Array(other)
        var row = Swift.Array(0...target.count)

        for (offset, element) in enumerated() {
            var diagonal = row[0]
            row[0] = offset + 1
            for index in target.indices {
                let above = row[index + 1]
                row[index + 1] = Swift.min(
                    above + 1,
                    row[index] + 1,
                    diagonal + (element == target[index] ? 0 : 1)
                )
                diagonal = above
            }
        }

        return row[target.count]
    }
}
