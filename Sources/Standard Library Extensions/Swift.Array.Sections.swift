extension Swift.Array {
    // UNFROZEN: its index of sections is a choice of the grouping code and can change.
    public struct Sections<SectionName: Swift.Hashable> {
        public private(set) var elements: [Element]

        public private(set) var names: [SectionName]
        private var positions: [Positions]
        private var positionByName: [SectionName: Int]

        public init() {
            elements = []
            names = []
            positions = []
            positionByName = [:]
        }

        public init(elements: [Element], sectionName: SectionName) {
            self.elements = elements
            names = elements.isEmpty ? [] : [sectionName]
            positions = []
            positionByName = [:]
        }

        public init(sectioned rows: some Swift.Sequence<(Element, SectionName)>) {
            self.init()
            let rows = Swift.Array(rows)
            elements.reserveCapacity(rows.count)
            for (element, name) in rows {
                let index = elements.count
                if names.isEmpty {
                    names.append(name)
                } else if !positions.isEmpty {
                    if let section = positionByName[name] {
                        positions[section].append(index)
                    } else {
                        positionByName[name] = names.count
                        names.append(name)
                        positions.append(Positions(range: index..<index + 1))
                    }
                } else if name != names[0] {
                    positionByName = [names[0]: 0, name: 1]
                    names.append(name)
                    positions = [Positions(range: 0..<index), Positions(range: index..<index + 1)]
                }
                elements.append(element)
            }
        }
    }
}

extension Swift.Array.Sections {
    public subscript(sectionName name: SectionName) -> Section? {
        index(ofSectionNamed: name).map { self[$0] }
    }

    public func contains(sectionName name: SectionName) -> Swift.Bool {
        index(ofSectionNamed: name) != nil
    }

    public func index(ofSectionNamed name: SectionName) -> Index? {
        positionByName.isEmpty ? names.firstIndex(of: name) : positionByName[name]
    }
}

extension Swift.Array.Sections: Swift.RandomAccessCollection {
    public typealias Index = Int

    public var startIndex: Index { 0 }

    public var endIndex: Index { names.count }

    public subscript(position: Index) -> Section {
        Section(
            name: names[position],
            base: elements,
            positions: positions.isEmpty ? Positions(range: elements.indices) : positions[position]
        )
    }
}

extension Swift.Array.Sections: Swift.Sendable where Element: Swift.Sendable, SectionName: Swift.Sendable {}

extension Swift.Array.Sections: Swift.Equatable where Element: Swift.Equatable {
    public static func == (lhs: Self, rhs: Self) -> Swift.Bool {
        lhs.elementsEqual(rhs)
    }
}
