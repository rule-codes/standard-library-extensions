import Testing

@testable import Standard_Library_Extensions

enum `Sequence Tests` {}

extension `Sequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Sequence Tests`.Test.Unit {
    @Test(arguments: [
        ([1, 2, 3, 4, 5], 15),
        ([10, 20, 30], 60),
        ([], 0),
        ([42], 42),
    ])
    func `sum returns correct total for integers`(testCase: ([Int], Int)) {
        let (array, expected) = testCase
        #expect(array.sum() == expected)
    }

    @Test
    func `sum works with floating point`() {
        let numbers = [1.5, 2.5, 3.0]
        #expect(numbers.sum() == 7.0)
    }

    @Test
    func `sum on empty sequence returns zero`() {
        let empty: [Int] = []
        #expect(empty.sum() == 0)
    }

    @Test(arguments: [
        ([1, 2, 3, 4, 5], 120),
        ([2, 3, 4], 24),
        ([10, 10], 100),
        ([7], 7),
    ])
    func `product returns correct result for integers`(testCase: ([Int], Int)) {
        let (array, expected) = testCase
        #expect(array.product() == expected)
    }

    @Test
    func `product on empty sequence returns one`() {
        let empty: [Int] = []
        #expect(empty.product() == 1)
    }

    @Test
    func `product with zero returns zero`() {
        let numbers = [1, 2, 0, 4, 5]
        #expect(numbers.product() == 0)
    }

    @Test
    func `product works with floating point`() {
        let numbers = [2.0, 2.5, 2.0]
        #expect(numbers.product() == 10.0)
    }

    @Test(arguments: [
        ([1, 2, 3, 4, 5], 3),
        ([10, 20, 30], 20),
        ([100], 100),
        ([2, 4, 6, 8], 5),
    ])
    func `mean returns correct average for integers`(testCase: ([Int], Int)) {
        let (array, expected) = testCase
        #expect(array.mean() == expected)
    }

    @Test
    func `mean on empty sequence returns nil`() {
        let empty: [Int] = []
        #expect(empty.mean() == nil)
    }

    @Test
    func `mean returns correct average for doubles`() {
        let numbers = [1.0, 2.0, 3.0, 4.0, 5.0]
        #expect(numbers.mean() == 3.0)
    }

    @Test
    func `mean handles fractional results`() {
        let numbers = [1.0, 2.0, 3.0]
        #expect(numbers.mean() == 2.0)
    }

    @Test
    func `mean on empty floating point sequence returns nil`() {
        let empty: [Double] = []
        #expect(empty.mean() == nil)
    }

    @Test(arguments: [
        ([1, 2, 3, 4, 5, 6], 3),
        ([1, 3, 5, 7], 0),
        ([2, 4, 6, 8], 4),
        ([], 0),
    ])
    func `count where predicate counts matching elements`(testCase: ([Int], Int)) {
        let (array, expected) = testCase
        #expect(array.count(where: { $0.isMultiple(of: 2) }) == expected)
    }

    @Test
    func `frequencies counts element occurrences`() {
        let numbers = [1, 2, 2, 3, 1, 4, 2]
        let result = numbers.frequencies()

        #expect(result[1] == 2)
        #expect(result[2] == 3)
        #expect(result[3] == 1)
        #expect(result[4] == 1)
    }

    @Test
    func `frequencies on string characters`() {
        let chars = Array("hello")
        let result = chars.frequencies()

        #expect(result["h"] == 1)
        #expect(result["e"] == 1)
        #expect(result["l"] == 2)
        #expect(result["o"] == 1)
    }

    @Test
    func `frequencies on empty sequence returns empty`() {
        let empty: [Int] = []
        #expect(empty.frequencies().isEmpty)
    }

    @Test
    func `frequencies with all unique elements`() {
        let numbers = [1, 2, 3, 4, 5]
        let result = numbers.frequencies()

        #expect(result.count == 5)
        #expect(result.values.allSatisfy { $0 == 1 })
    }
}

private struct Seeded: Swift.RandomNumberGenerator {
    var state: UInt64

    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var mixed = state
        mixed = (mixed ^ (mixed >> 30)) &* 0xBF58_476D_1CE4_E5B9
        mixed = (mixed ^ (mixed >> 27)) &* 0x94D0_49BB_1331_11EB
        return mixed ^ (mixed >> 31)
    }
}

private struct Item: Equatable {
    let key: Int
    let position: Int
}

private func items(_ length: Int, keys: Int, seed: UInt64) -> [Item] {
    var generator = Seeded(state: seed)
    return (0..<length).map { Item(key: Int.random(in: 0..<keys, using: &generator), position: $0) }
}

private func ascends(_ left: Item, _ right: Item) -> Bool {
    left.key < right.key
}

private func ordered(_ array: [Item]) -> [Item] {
    array.sorted { ($0.key, $0.position) < ($1.key, $1.position) }
}

extension `Sequence Tests`.Test.Unit {
    @Test(arguments: [0, 1, 2, 7, 64, 200])
    func `Least and greatest match a stable sort`(length: Int) {
        let array = items(length, keys: 5, seed: UInt64(length))
        let sorted = ordered(array)
        for count in [0, 1, 2, 3, length / 2, length, length + 3] {
            #expect(array.min(count: count, by: ascends) == Array(sorted.prefix(count)))
            #expect(array.max(count: count, by: ascends) == Array(sorted.suffix(count)))
        }
        let extremes = array.extremes(by: ascends)
        #expect(extremes?.min == sorted.first)
        #expect(extremes?.max == sorted.last)
    }

    @Test
    func `The least few cost about one comparison for each element`() {
        var generator = Seeded(state: 7)
        let numbers = (0..<10_000).map { _ in Int.random(in: 0..<1_000_000, using: &generator) }
        var comparisons = 0
        let least = numbers.min(count: 10) {
            comparisons += 1
            return $0 < $1
        }
        #expect(least == Array(numbers.sorted().prefix(10)))
        #expect(comparisons < 12_000)
    }

    @Test
    func `Partitioning into two arrays matches filtering`() {
        let array = items(100, keys: 4, seed: 3)
        let parts = array.partitioned { $0.key.isMultiple(of: 2) }
        #expect(parts.satisfying == array.filter { $0.key.isMultiple(of: 2) })
        #expect(parts.failing == array.filter { !$0.key.isMultiple(of: 2) })
    }
}

extension `Sequence Tests`.Test.Unit {
    @Test
    func `An order that cannot throw gives the least few without try`() {
        let numbers: [Int] = [3, 1, 2].min(count: 2, by: { $0 < $1 })
        #expect(numbers == [1, 2])
    }

    @Test
    func `The error of the order of the least few is passed on`() {
        #expect(Refused.caught { () throws(Refused) in try [3, 1, 2].min(count: 2, by: Refused.always) } == Refused())
    }

    @Test
    func `An order that cannot throw gives the greatest few without try`() {
        let numbers: [Int] = [3, 1, 2].max(count: 2, by: { $0 < $1 })
        #expect(numbers == [2, 3])
    }

    @Test
    func `The error of the order of the greatest few is passed on`() {
        #expect(Refused.caught { () throws(Refused) in try [3, 1, 2].max(count: 2, by: Refused.always) } == Refused())
    }

    @Test
    func `An order that cannot throw gives the extremes without try`() {
        let extremes = [3, 1, 2].extremes(by: { $0 < $1 })
        #expect(extremes?.min == 1)
        #expect(extremes?.max == 3)
    }

    @Test
    func `The error of the order of the extremes is passed on`() {
        #expect(Refused.caught { () throws(Refused) in try [3, 1, 2].extremes(by: Refused.always) } == Refused())
    }

    @Test
    func `A test that cannot throw parts a sequence without try`() {
        let parts = [1, 2, 3].partitioned(where: { $0 > 1 })
        #expect(parts.satisfying == [2, 3])
        #expect(parts.failing == [1])
    }

    @Test
    func `The error of the parting test is passed on`() {
        #expect(Refused.caught { () throws(Refused) in try [1, 2].partitioned(where: Refused.always) } == Refused())
    }
}

extension `Sequence Tests`.Test.Unit {
    @Test
    func `Elements with different keys are found by their keys`() {
        let words = ["one", "three", "seventeen"]
        #expect(words.dictionary(keyedBy: \.count) == .success([3: "one", 5: "three", 9: "seventeen"]))
    }

    @Test
    func `The first key that comes again is the failure`() {
        let words = ["one", "three", "two", "seven"]
        #expect(words.dictionary(keyedBy: \.count) == .failure([Int: String].Duplicate(key: 3)))
    }

    @Test
    func `A rule settles equal keys in order`() {
        let words = ["one", "three", "two", "six"]
        #expect(words.dictionary(keyedBy: \.count, uniquing: { $0 + $1 }) == [3: "onetwosix", 5: "three"])
        #expect(words.dictionary(keyedBy: \.count, uniquing: { first, _ in first }) == [3: "one", 5: "three"])
        #expect(words.dictionary(keyedBy: \.count, uniquing: { _, last in last }) == [3: "six", 5: "three"])
    }

    @Test
    func `No elements give no entries`() {
        #expect([String]().dictionary(keyedBy: \.count) == .success([:]))
        #expect([String]().dictionary(keyedBy: \.count, uniquing: { first, _ in first }).isEmpty)
    }

    @Test
    func `An optional element that is nothing still counts as present`() {
        let keyed = [Int?.none, .none].dictionary(keyedBy: { $0 == nil })
        #expect(keyed == .failure([Bool: Int?].Duplicate(key: true)))
    }

    @Test
    func `The error of the key is passed on and is no duplicate`() {
        #expect(Refused.caught { () throws(Refused) in try [1, 1].dictionary(keyedBy: Refused.always) } == Refused())
    }

    @Test
    func `The errors of the key and of the rule are passed on`() {
        let key = Refused.caught { () throws(Refused) in
            try [1, 1].dictionary(keyedBy: Refused.always, uniquing: { first, _ throws(Refused) in first })
        }
        #expect(key == Refused())
        let rule = Refused.caught { () throws(Refused) in
            try [1, 1].dictionary(keyedBy: { number throws(Refused) in number }, uniquing: { _, _ throws(Refused) in throw Refused() })
        }
        #expect(rule == Refused())
    }
}
