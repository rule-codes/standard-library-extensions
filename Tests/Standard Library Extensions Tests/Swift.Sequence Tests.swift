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
    func `Extremes match a stable sort`(length: Int) {
        let array = items(length, keys: 5, seed: UInt64(length))
        let sorted = ordered(array)
        let extremes = array.extremes(by: ascends)
        #expect(extremes?.min == sorted.first)
        #expect(extremes?.max == sorted.last)
    }

    @Test(arguments: [0, 1, 2, 7, 64, 200])
    func `A stable sort keeps the order of equal keys`(length: Int) {
        var array = items(length, keys: 5, seed: UInt64(length))
        let sorted = ordered(array)
        array.sort(stably: ascends)
        #expect(array == sorted)
    }

    @Test(arguments: 15..<72)
    func `Two sorted runs in the wrong order are merged in place`(length: Int) {
        for first in 0...length {
            var array = (0..<length).map { Item(key: ($0 + first) % length / 2, position: $0) }
            let sorted = ordered(array)
            array.sort(stably: ascends)
            #expect(array == sorted)
        }
    }

    @Test
    func `A slice is sorted at its own positions`() {
        var slice = Array(0..<40).reversed().map(\.self)[3..<33]
        slice.sort(stably: { $0 < $1 })
        #expect(slice.startIndex == 3)
        #expect(Array(slice) == Array(7..<37))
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
    func `An order that cannot throw gives the extremes without try`() {
        let extremes = [3, 1, 2].extremes(by: { $0 < $1 })
        #expect(extremes?.min == 1)
        #expect(extremes?.max == 3)
    }

    @Test(arguments: zip([1, 2, 3, 4, 5, 6], [0, 1, 3, 4, 6, 7]))
    func `The extremes of a length take this many comparisons`(length: Int, comparisons: Int) {
        var calls = 0
        _ = (0..<length).extremes(by: {
            calls += 1
            return $0 < $1
        })
        #expect(calls == comparisons)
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

extension `Sequence Tests`.Test.Unit {
    @Test
    func `A sum or product that does not fit is nothing`() {
        #expect([Int8.max].sum() == .max)
        #expect([Int8.max, 1].sum() == nil)
        #expect([Int8.min, -1].sum() == nil)
        #expect([UInt8](repeating: 1, count: 255).sum() == 255)
        #expect([UInt8](repeating: 1, count: 256).sum() == nil)
        #expect([Int8(64), -2].product() == .min)
        #expect([Int8(64), 2].product() == nil)
    }

    @Test
    func `A mean is right where the sum does not fit`() {
        #expect([Int.max, .max].mean() == .max)
        #expect([Int.min, .min, .min].mean() == .min)
        #expect([Int.max, .max, .min].mean() == Int.max / 3)
        #expect([UInt8](repeating: 200, count: 300).mean() == 200)
        #expect([Int8](repeating: -128, count: 128).mean() == -128)
        #expect([Int8](repeating: -128, count: 300).mean() == -128)
        #expect([UInt128.max, .max, 2].mean() == UInt128.max / 3 * 2)
    }

    @Test(arguments: 1...400)
    func `A mean of bytes is the wide sum over the count, towards zero`(length: Int) {
        var generator = Seeded(state: UInt64(length))
        let signed = (0..<length).map { _ in Int8.random(in: .min ... .max, using: &generator) }
        let low = signed.map { $0 / 4 - 96 }
        let high = signed.map { $0 / 4 + 95 }
        for bytes in [signed, low, high] {
            #expect(bytes.mean().map(Int.init) == bytes.reduce(0) { $0 + Int($1) } / length)
        }
        let unsigned = signed.map { UInt8(bitPattern: $0) }
        #expect(unsigned.mean().map(Int.init) == unsigned.reduce(0) { $0 + Int($1) } / length)
    }
}
