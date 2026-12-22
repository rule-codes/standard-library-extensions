import Testing

@testable import Standard_Library_Extensions

enum `Collection Tests` {}

extension `Collection Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }

    struct Stop: Swift.Error {}
}

extension `Collection Tests`.Test.Unit {
    @Test
    func `Element at returns element for valid index`() {
        let array = [1, 2, 3, 4, 5]
        #expect(array.element(at: 0) == 1)
        #expect(array.element(at: 2) == 3)
        #expect(array.element(at: 4) == 5)
    }

    @Test
    func `Element at with string`() {
        let string = "Hello"
        let index = string.index(string.startIndex, offsetBy: 1)
        #expect(string.element(at: index) == "e")
        #expect(string.element(at: string.startIndex) == "H")
    }

    @Test
    func `Element at with dictionary values`() {
        let dict = ["a": 1, "b": 2, "c": 3]
        let values = Array(dict.values.sorted())
        #expect(values.element(at: 0) == 1)
        #expect(values.element(at: 1) == 2)
        #expect(values.element(at: 2) == 3)
    }

    @Test
    func `Element at returns nil for out of bounds positive index`() {
        let array = [1, 2, 3]
        #expect(array.element(at: 10) == nil)
        #expect(array.element(at: 100) == nil)
    }

    @Test
    func `Element at returns nil for negative index`() {
        let array = [1, 2, 3]
        #expect(array.element(at: -1) == nil)
        #expect(array.element(at: -10) == nil)
    }

    @Test
    func `Element at on empty collection`() {
        let empty: [Int] = []
        #expect(empty.element(at: 0) == nil)
        #expect(empty.element(at: 1) == nil)
    }

    @Test
    func `Element at with ArraySlice`() {
        let array = [1, 2, 3, 4, 5]
        let slice = array[1...3]
        #expect(slice.element(at: 1) == 2)
        #expect(slice.element(at: 2) == 3)
        #expect(slice.element(at: 3) == 4)
        #expect(slice.element(at: 0) == nil)
        #expect(slice.element(at: 4) == nil)
    }

    @Test
    func `Element at with ContiguousArray`() {
        let array: ContiguousArray = [10, 20, 30]
        #expect(array.element(at: 0) == 10)
        #expect(array.element(at: 2) == 30)
        #expect(array.element(at: 3) == nil)
    }

    @Test
    func `Natural transformation preserves structure`() {

        let collection = [1, 2, 3]

        let validResult = collection.element(at: 1)
        #expect(validResult != nil)
        #expect(validResult == collection[1])

        let invalidResult = collection.element(at: 10)
        #expect(invalidResult == nil)
    }

    @Test
    func `Totality property - never traps`() {
        let array = [1, 2, 3]

        _ = array.element(at: -100)
        _ = array.element(at: 100)
        _ = array.element(at: Int.max)

        #expect(Bool(true))
    }

    @Test
    func `Elements in returns the slice for a valid range`() {
        let string = "Hello"
        let range = string.index(after: string.startIndex)..<string.endIndex
        #expect(string.elements(in: range) == "ello")
    }

    @Test
    func `Elements in returns nil for an out of bounds range`() {
        let slice = [1, 2, 3, 4, 5][1...3]
        #expect(slice.elements(in: 1..<4) == [2, 3, 4])
        #expect(slice.elements(in: 0..<2) == nil)
        #expect(slice.elements(in: 2..<5) == nil)
    }

    @Test
    func `Array elements in a half-open range`() {
        let array = [1, 2, 3, 4, 5]
        #expect(array.elements(in: 1..<3) == [2, 3])
        #expect(array.elements(in: 0..<5) == [1, 2, 3, 4, 5])
        #expect(array.elements(in: 2..<2) == [])
        #expect(array.elements(in: -1..<2) == nil)
        #expect(array.elements(in: 3..<6) == nil)
    }

    @Test
    func `Array elements in a closed range`() {
        let array = [1, 2, 3, 4, 5]
        #expect(array.elements(in: 1...3) == [2, 3, 4])
        #expect(array.elements(in: 0...4) == [1, 2, 3, 4, 5])
        #expect(array.elements(in: -1...2) == nil)
        #expect(array.elements(in: 3...5) == nil)
    }
}

extension `Collection Tests`.Test.Unit {
    @Test func `Elements come in order, in runs of at most the count`() {
        var runs: [[Int]] = []
        Array(1...7).forEach(maximum: 3) { runs.append(Array($0)) }
        #expect(runs == [[1, 2, 3], [4, 5, 6], [7]])
    }

    @Test func `No elements means no call`() {
        var calls = 0
        [Int]().forEach(maximum: 3) { _ in calls += 1 }
        #expect(calls == 0)
    }

    @Test func `A count below one is one`() {
        var counts: [Int] = []
        [1, 2].forEach(maximum: 0) { counts.append($0.count) }
        #expect(counts == [1, 1])
    }

    @Test func `A collection indexed by something other than a number is walked too`() {
        var runs: [Swift.String] = []
        "abcde".forEach(maximum: 2) { runs.append(Swift.String($0)) }
        #expect(runs == ["ab", "cd", "e"])
    }

    @Test func `An error from the body stops the walk`() {
        var seen = 0
        #expect(throws: `Collection Tests`.Stop.self) {
            try Array(1...9).forEach(maximum: 2) { (_: ArraySlice<Int>) throws(`Collection Tests`.Stop) in
                seen += 1
                if seen == 2 { throw `Collection Tests`.Stop() }
            }
        }
        #expect(seen == 2)
    }
}
