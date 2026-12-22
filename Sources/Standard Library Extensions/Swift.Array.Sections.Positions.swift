extension Swift.Array.Sections {
    struct Positions {
        var range: Swift.Range<Int>
        var overflow: [Int] = []
    }
}

extension Swift.Array.Sections.Positions {
    var count: Int {
        range.count + overflow.count
    }

    subscript(position: Int) -> Int {
        position < range.count
            ? range.lowerBound + position
            : overflow[position - range.count]
    }

    mutating func append(_ index: Int) {
        if index == range.upperBound {
            range = range.lowerBound..<index + 1
        } else {
            overflow.append(index)
        }
    }
}

extension Swift.Array.Sections.Positions: Swift.Sendable {}
