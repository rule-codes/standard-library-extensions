import Testing

@testable import Standard_Library_Extensions

enum `Collection Trimming Tests` {}

extension `Collection Trimming Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Collection Trimming Tests`.Test.Unit {
    struct Forward: Swift.Collection {
        let elements: [Int]
        var startIndex: Int { elements.startIndex }
        var endIndex: Int { elements.endIndex }
        subscript(position: Int) -> Int { elements[position] }
        func index(after index: Int) -> Int { index + 1 }
    }

    struct Failed: Swift.Error, Equatable {}

    @Test
    func `a forward collection is trimmed at both ends`() {
        let forward = Forward(elements: [0, 1, 2, 0])
        #expect(Array(forward.trimming(where: { $0 == 0 })) == [1, 2])
        #expect(Array(forward.trimming([0])) == [1, 2])
        #expect(Forward(elements: [0, 0]).trimming(where: { $0 == 0 }).isEmpty)
    }

    @Test
    func `a bidirectional collection is trimmed at both ends`() {
        #expect([0, 1, 2, 0].trimming(where: { $0 == 0 }) == [1, 2])
        #expect([0, 1, 2, 0].trimming([0]) == [1, 2])
    }

    @Test
    func `trimming keeps interior matching elements`() {
        #expect([0, 1, 0, 2, 0].trimming([0]) == [1, 0, 2])
    }

    @Test
    func `trimming with a predicate matches the set form`() {
        let values = [9, 5, 1, 2, 5, 9]
        let set: Set<Int> = [5, 9]
        #expect(values.trimming(set) == values.trimming(where: set.contains))
        #expect(values.trimming(set) == [1, 2])
    }

    @Test
    func `trimming an empty collection or only matching elements yields an empty subsequence`() {
        #expect([Int]().trimming([0]).isEmpty)
        #expect([0, 0, 0].trimming([0]).isEmpty)
    }

    @Test
    func `trimming with an empty set changes nothing`() {
        #expect([1, 2].trimming(Set<Int>()) == [1, 2])
    }

    @Test
    func `a string is trimmed of characters`() {
        let set: Set<Character> = [" ", "-"]
        #expect(" -a- ".trimming(where: { $0 == " " }) == "-a-")
        #expect(" -a- ".trimming(set) == "a")
        #expect(" -a- ".dropFirst().trimming(set) == "a")
    }

    @Test
    func `split at an index gives the parts before and from it`() throws {
        let (front, back) = try #require([1, 2, 3].split(at: 1))
        #expect(front == [1])
        #expect(back == [2, 3])
    }

    @Test
    func `split at either end gives one empty part, and outside nothing`() throws {
        let (none, all) = try #require([1, 2].split(at: 0))
        #expect(none.isEmpty && all == [1, 2])
        let (whole, rest) = try #require([1, 2].split(at: 2))
        #expect(whole == [1, 2] && rest.isEmpty)
        #expect([1, 2].split(at: -1) == nil)
        #expect([1, 2].split(at: 3) == nil)
    }

    @Test
    func `contiguous storage passes on a typed error`() throws {
        let array = [1, 2, 3]
        let count = try unsafe array.withContiguousStorageIfAvailable { buffer throws(Failed) -> Int in buffer.count }
        #expect(count == 3)
        #expect(throws: Failed()) {
            _ = try unsafe array.withContiguousStorageIfAvailable { _ throws(Failed) -> Int in throw Failed() }
        }
        let forward = try unsafe Forward(elements: [1]).withContiguousStorageIfAvailable { buffer throws(Failed) -> Int in
            buffer.count
        }
        #expect(forward == nil)
    }

    @Test
    func `a test that cannot throw trims without try`() {
        let trimmed: ArraySlice<Int> = [0, 1, 0].trimming(where: { $0 == 0 })
        #expect(trimmed == [1])
    }

    @Test
    func `the error of the trimming test is passed on`() {
        #expect(Refused.caught { () throws(Refused) in try [1, 2].trimming(where: Refused.always) } == Refused())
    }
}
