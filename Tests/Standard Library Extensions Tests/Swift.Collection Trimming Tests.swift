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
    func `a string is trimmed of characters`() {
        let set: Set<Character> = [" ", "-"]
        #expect(String.trimming(" -a- ", where: { $0 == " " }) == "-a-")
        #expect(String.trimming(" -a- ", of: set) == "a")
        #expect(" -a- ".trimming(where: { $0 == "-" || $0 == " " }) == "a")
        let substring: Substring = " -a- ".trimming(set)
        let string: String = " -a- ".trimming(set)
        #expect(substring == "a")
        #expect(string == "a")
    }

    @Test
    func `split at an index gives the parts before and from it`() {
        let (front, back) = [1, 2, 3].split(at: 1)
        #expect(front == [1])
        #expect(back == [2, 3])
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
}
