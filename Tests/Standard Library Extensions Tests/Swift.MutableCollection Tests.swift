import Testing

@testable import Standard_Library_Extensions

enum `MutableCollection Tests` {}

extension `MutableCollection Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `MutableCollection Tests`.Test.Unit {
    @Test
    func `Moving one element forward lands it before the destination`() {
        #expect(["a", "b", "c", "d"].moving(offsets: [0], to: 3) == ["b", "c", "a", "d"])
    }

    @Test
    func `Moving several elements keeps their order`() {
        #expect([1, 2, 3, 4, 5].moving(offsets: [1, 3], to: 0) == [2, 4, 1, 3, 5])
    }

    @Test
    func `Unsorted and repeated offsets are normalised`() {
        #expect([1, 2, 3, 4, 5].moving(offsets: [3, 1, 3], to: 0) == [2, 4, 1, 3, 5])
    }

    @Test
    func `Moving to the end appends`() {
        #expect([1, 2, 3].moving(offsets: [0], to: 3) == [2, 3, 1])
    }

    @Test
    func `A destination inside the moved block is an identity`() {
        #expect([1, 2, 3].moving(offsets: [1], to: 2) == [1, 2, 3])
    }

    @Test
    func `The mutating form works in place`() {
        var array = [1, 2, 3]
        array.move(offsets: [2], to: 0)
        #expect(array == [3, 1, 2])
    }

    @Test
    func `The non-mutating form keeps the receiver's type`() {
        let moved = ContiguousArray([1, 2, 3]).moving(offsets: [2], to: 0)
        #expect(moved == ContiguousArray([3, 1, 2]))
    }

    @Test
    func `Any sequence lifts into the container the caller names`() {
        let moved: ContiguousArray<Int> = (1...3).moving(offsets: [2], to: 0)
        #expect(moved == ContiguousArray([3, 1, 2]))
    }
}

private func ranges(_ length: Int) -> [Range<Int>] {
    (0...length).flatMap { low in (low...length).map { low..<$0 } }
}

private func numbers(_ length: Int) -> [Int] {
    (0..<length).map { ($0 &* 31 &+ 7) % 5 * 100 + $0 }
}

private func even(_ value: Int) -> Bool {
    (value / 100).isMultiple(of: 2)
}

extension `MutableCollection Tests`.Test.Unit {
    @Test(arguments: [0, 1, 6, 13])
    func `Rotating a subrange swaps its two parts`(length: Int) {
        let array = numbers(length)
        for range in ranges(length) {
            for start in range.lowerBound...range.upperBound {
                var rotated = array
                let position = rotated.rotate(in: range, to: start)
                var expected = array
                expected.replaceSubrange(range, with: array[start..<range.upperBound] + array[range.lowerBound..<start])
                #expect(rotated == expected)
                #expect(position == range.lowerBound + (range.upperBound - start))
            }
        }
    }

    @Test
    func `Rotating a whole collection gives where the old first element went`() {
        var array = [1, 2, 3, 4, 5]
        #expect(array.rotate(to: 2) == 3)
        #expect(array == [3, 4, 5, 1, 2])
    }

    @Test(arguments: [0, 1, 6, 13])
    func `Separating and partitioning a subrange agree with filtering`(length: Int) {
        let array = numbers(length)
        for range in ranges(length) {
            let kept = array[range].filter { !even($0) }
            let gathered = array[range].filter(even)
            let boundary = range.lowerBound + kept.count

            var separated = array
            #expect(separated.separate(in: range, where: even) == boundary)
            var expected = array
            expected.replaceSubrange(range, with: kept + gathered)
            #expect(separated == expected)

            var partitioned = array
            #expect(partitioned.partition(in: range, where: even) == boundary)
            #expect(partitioned[range.lowerBound..<boundary].sorted() == kept.sorted())
            #expect(partitioned[boundary..<range.upperBound].sorted() == gathered.sorted())
            #expect(partitioned[..<range.lowerBound] == array[..<range.lowerBound])
            #expect(partitioned[range.upperBound...] == array[range.upperBound...])
        }
    }

    @Test
    func `Separating a whole collection keeps both orders`() {
        var array = [1, 2, 3, 4, 5, 6]
        #expect(array.separate { $0.isMultiple(of: 2) } == 3)
        #expect(array == [1, 3, 5, 2, 4, 6])
    }
}

private func failing(after limit: Int) -> (Int) throws(Refused) -> Bool {
    var calls = 0
    return { number throws(Refused) in
        guard calls < limit else { throw Refused() }
        calls += 1
        return even(number)
    }
}

extension `MutableCollection Tests`.Test.Unit {
    @Test
    func `A test that cannot throw separates and partitions without try`() {
        var whole = [1, 2, 3, 4]
        let first: Int = whole.separate(where: { $0 < 3 })
        #expect(first == 2)
        #expect(whole == [3, 4, 1, 2])
        var part = [1, 2, 3, 4]
        let second: Int = part.separate(in: 0..<3, where: { $0 < 3 })
        #expect(second == 1)
        #expect(part == [3, 1, 2, 4])
        var parted = [1, 2, 3, 4]
        let third: Int = parted.partition(in: 0..<3, where: { $0 < 3 })
        #expect(third == 1)
        #expect(parted[0] == 3)
    }

    @Test(arguments: 0..<13)
    func `An error while separating a whole collection leaves every element`(limit: Int) {
        let array = numbers(13)
        var changed = array
        #expect(Refused.caught { () throws(Refused) in try changed.separate(where: failing(after: limit)) } == Refused())
        #expect(changed.sorted() == array.sorted())
    }

    @Test(arguments: 0..<11)
    func `An error while separating a subrange leaves every element`(limit: Int) {
        let array = numbers(13)
        var changed = array
        #expect(Refused.caught { () throws(Refused) in try changed.separate(in: 1..<12, where: failing(after: limit)) } == Refused())
        #expect(changed.sorted() == array.sorted())
        #expect(changed[0] == array[0] && changed[12] == array[12])
    }

    @Test(arguments: 0..<11)
    func `An error while partitioning a subrange leaves every element`(limit: Int) {
        let array = numbers(13)
        var changed = array
        #expect(Refused.caught { () throws(Refused) in try changed.partition(in: 1..<12, where: failing(after: limit)) } == Refused())
        #expect(changed.sorted() == array.sorted())
        #expect(changed[0] == array[0] && changed[12] == array[12])
    }
}
