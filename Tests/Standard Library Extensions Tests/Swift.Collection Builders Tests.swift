import Testing

@testable import Standard_Library_Extensions

enum `Collection Builders Tests` {}

extension `Collection Builders Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Collection Builders Tests`.Test.Unit {
    @Test
    func `a sequence component is taken element by element`() {
        let array: [Int] = .init { 1...3 }
        #expect(array == [1, 2, 3])
        #expect(ContiguousArray<Int> { 1...3 } == [1, 2, 3])
        #expect(ArraySlice<Int> { 1...3 } == [1, 2, 3])
        #expect(Set<Int> { 1...3 } == [1, 2, 3])
    }

    @Test
    func `a dictionary component that repeats a key keeps the later value`() {
        let pairs: [(String, Int)] = [("a", 1), ("a", 2)]
        let listed: [String: Int] = .init { pairs }
        let zipped: [String: Int] = .init { zip(["b", "b"], [1, 2]) }
        let looped: [String: Int] = .init { for value in [1, 2] { ("c", value) } }
        #expect(listed == ["a": 2])
        #expect(zipped == ["b": 2])
        #expect(looped == ["c": 2])
    }

    @Test
    func `a dictionary's keys are mapped, compact mapped and inverted`() {
        let dictionary = ["a": 1, "bb": 2]
        #expect(dictionary.mapKeys { $0.count } == [1: 1, 2: 2])
        #expect(dictionary.compactMapKeys { $0.count > 1 ? $0 : nil } == ["bb": 2])
        #expect(dictionary.inverted() == [1: "a", 2: "bb"])
    }

    @Test
    func `an array with one element removed or inserted`() {
        #expect([1, 2, 3].removing(at: 1) == [1, 3])
        #expect([1, 3].inserting(2, at: 1) == [1, 2, 3])
        #expect([1, 2].removing(at: 0) == [2])
        #expect([1, 2].inserting(0, at: 0) == [0, 1, 2])
        #expect([1, 2].inserting(3, at: 2) == [1, 2, 3])
    }

    @Test(arguments: [-1, 2, .min, .max])
    func `an array has nothing to remove outside its elements`(index: Int) {
        #expect([1, 2].removing(at: index) == nil)
        #expect([1, 2].inserting(3, at: index == 2 ? 3 : index) == nil)
    }

    @Test
    func `a success before a part that may be missing is the first success`() {
        struct Failed: Swift.Error {}
        let skipped = Bool.random() && false
        let first = Result<Int, Failed>.first {
            Result<Int, Failed>.success(1)
            if skipped { 2 }
        }
        #expect(first.success == 1)
    }

    @Test
    func `first of a result builder loop is the first success`() {
        struct Failed: Swift.Error {}
        let results: [Result<Int, Failed>] = [.failure(Failed()), .success(2), .success(3)]
        let first: Result<Int, Failed>? = Result<Int, Failed>.first {
            for result in results { result }
        }
        #expect(first?.success == 2)
        let failures: [Result<Int, Failed>] = [.failure(Failed())]
        let last: Result<Int, Failed>? = Result<Int, Failed>.first {
            for result in failures { result }
        }
        #expect(last?.failure != nil)
        let skipped = Bool.random() && false
        let kept = Result<Int, Failed>.first {
            Result<Int, Failed>.failure(Failed())
            if skipped { 1 }
        }
        #expect(kept.failure != nil)
    }
}
