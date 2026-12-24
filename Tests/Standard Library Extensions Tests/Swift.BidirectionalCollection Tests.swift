import Standard_Library_Extensions
import Testing

@Suite
struct `Swift.BidirectionalCollection Tests` {
    static let bases: [[Int]] = {
        var generator = Seeded(state: 7)
        return [[], [0], [1], [0, 0, 0], [1, 1, 1], [0, 1, 0], [1, 0, 1]]
            + (0..<60).map { _ in (0..<Int.random(in: 0...9, using: &generator)).map { _ in Int.random(in: 0...1, using: &generator) } }
    }()

    @Test(arguments: bases)
    func `The suffix that passes is what a reversed prefix gives`(base: [Int]) {
        let expected = Array(base.reversed().prefix { $0 == 0 }.reversed())
        #expect(Array(base.suffix(while: { $0 == 0 })) == expected)
        #expect(base.index(ofSuffix: { $0 == 0 }) == base.count - expected.count)
        #expect(Array(base.trimming(suffix: { $0 == 0 })) == Array(base.dropLast(expected.count)))
        var trimmed = base
        trimmed.trim(suffix: { $0 == 0 })
        #expect(trimmed == Array(base.dropLast(expected.count)))
    }

    @Test(arguments: bases)
    func `The prefix that passes ends where the rest begins`(base: [Int]) {
        #expect(base.index(afterPrefix: { $0 == 0 }) == base.prefix { $0 == 0 }.count)
        #expect(Array(base[base.index(afterPrefix: { $0 == 0 })...]) == Array(base.drop { $0 == 0 }))
    }

    @Test
    func `A slice is trimmed by its own indices`() {
        var slice = [9, 0, 1, 0, 0, 9][1..<5]
        #expect(slice.index(ofSuffix: { $0 == 0 }) == 3)
        #expect(slice.index(afterPrefix: { $0 == 0 }) == 2)
        slice.trim(suffix: { $0 == 0 })
        #expect(slice == [0, 1])
    }

    @Test
    func `Text is trimmed at its end only`() {
        #expect("  a b  ".trimming(suffix: { $0 == " " }) == "  a b")
        #expect("a12".suffix(while: { $0.isNumber }) == "12")
        var text = "  a b  "
        text.trim(suffix: { $0 == " " })
        #expect(text == "  a b")
    }

    @Test(arguments: bases)
    func `A collection ends with each of its suffixes and with nothing longer`(base: [Int]) {
        for count in 0...base.count {
            #expect(base.ends(with: base.suffix(count)))
        }
        #expect(!base.ends(with: [2] + base))
        #expect(!base.ends(with: base + [2]))
    }

    @Test(arguments: bases)
    func `Ending with another equals starting with it reversed`(base: [Int]) {
        for other in Self.bases {
            #expect(base.ends(with: other) == base.reversed().starts(with: other.reversed()))
        }
    }

    @Test
    func `Elements of two types are compared by the caller's test`() {
        #expect([1, 2, 3].ends(with: ["2", "3"], by: { String($0) == $1 }))
        #expect(![1, 2, 3].ends(with: ["1", "3"], by: { String($0) == $1 }))
    }
}

extension `Swift.BidirectionalCollection Tests` {
    @Test
    func `A test that cannot throw finds the start of a suffix without try`() {
        let result: Int = [0, 1, 0].index(ofSuffix: { $0 == 0 })
        #expect(result == 2)
    }

    @Test
    func `The error of a test that finds the start of a suffix is passed on`() {
        #expect(Refused.caught { () throws(Refused) in try [0, 1, 0].index(ofSuffix: Refused.always) } == Refused())
    }

    @Test
    func `A test that cannot throw gives a suffix without try`() {
        let result: ArraySlice<Int> = [0, 1, 0].suffix(while: { $0 == 0 })
        #expect(result == [0])
    }

    @Test
    func `The error of a test that gives a suffix is passed on`() {
        #expect(Refused.caught { () throws(Refused) in try [0, 1, 0].suffix(while: Refused.always) } == Refused())
    }

    @Test
    func `A test that cannot throw trims the end without try`() {
        let result: ArraySlice<Int> = [0, 1, 0].trimming(suffix: { $0 == 0 })
        #expect(result == [0, 1])
    }

    @Test
    func `The error of a test that trims the end is passed on`() {
        #expect(Refused.caught { () throws(Refused) in try [0, 1, 0].trimming(suffix: Refused.always) } == Refused())
    }

    @Test
    func `A test that cannot throw compares the end without try`() {
        let result: Bool = [0, 1, 0].ends(with: [1, 0], by: { $0 == $1 })
        #expect(result == true)
    }

    @Test
    func `The error of a test that compares the end is passed on`() {
        #expect(Refused.caught { () throws(Refused) in try [0, 1, 0].ends(with: [1, 0], by: Refused.always) } == Refused())
    }

    @Test
    func `A test that cannot throw trims in place without try`() {
        var numbers = [0, 1, 0]
        numbers.trim(suffix: { $0 == 0 })
        #expect(numbers == [0, 1])
    }

    @Test
    func `An error while trimming in place leaves every element`() {
        var numbers = [0, 1, 0, 0]
        let error = Refused.caught { () throws(Refused) in
            try numbers.trim(suffix: { number throws(Refused) in
                guard number == 0 else { throw Refused() }
                return true
            })
        }
        #expect(error == Refused())
        #expect(numbers == [0, 1, 0, 0])
    }
}

extension `Swift.BidirectionalCollection Tests` {
    struct Seeded: RandomNumberGenerator {
        var state: UInt64

        mutating func next() -> UInt64 {
            state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
            return state ^ (state >> 29)
        }
    }
}
