extension Swift.Array.Sections {
    // UNFROZEN: its index into the elements is a choice of the grouping code and can change.
    public struct Section: Swift.Identifiable {
        public let name: SectionName

        private let base: [Element]
        private let positions: Positions

        init(name: SectionName, base: [Element], positions: Positions) {
            self.name = name
            self.base = base
            self.positions = positions
        }
    }
}

extension Swift.Array.Sections.Section {
    public var id: SectionName {
        name
    }
}

extension Swift.Array.Sections.Section: Swift.RandomAccessCollection {
    public typealias Index = Int

    public var startIndex: Index {
        0
    }

    public var endIndex: Index {
        positions.count
    }

    public subscript(position: Index) -> Element {
        base[positions[position]]
    }
}

extension Swift.Array.Sections.Section: Swift.Sendable where Element: Swift.Sendable, SectionName: Swift.Sendable {}

extension Swift.Array.Sections.Section: Swift.Equatable where Element: Swift.Equatable {
    public static func == (lhs: Self, rhs: Self) -> Swift.Bool {
        lhs.name == rhs.name && lhs.elementsEqual(rhs)
    }
}
