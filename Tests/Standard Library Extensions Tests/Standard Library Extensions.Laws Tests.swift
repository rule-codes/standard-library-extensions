import Standard_Library_Extensions_Test_Support
import Testing

enum `Laws Tests` {}

extension `Laws Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Laws Tests`.Test.Unit {
    typealias Laws = `Standard Library Extensions`.Laws

    struct Failed: Swift.Error, Equatable {
        let code: Int
    }

    actor Counter {
        var count = 0

        func set(_ value: Int) { count = value }
    }

    struct Listed: RandomNumberGenerator {
        var values: [UInt64]

        mutating func next() -> UInt64 { values.removeFirst() }
    }

    struct Failing: AsyncSequence, Sendable {
        struct Iterator: AsyncIteratorProtocol {
            var remaining: Int

            mutating func next() async throws -> Int? {
                guard remaining > 0 else { throw Failed(code: 0) }
                remaining -= 1
                return remaining
            }
        }

        let count: Int

        func makeAsyncIterator() -> Iterator { Iterator(remaining: count) }
    }

    @Test(arguments: [[true, true], [true, false], [false, true], [false, false]])
    func `builders evaluate every component`(values: [Bool]) {
        #expect(Laws.builders(evaluateEvery: values))
    }

    @Test
    func `a dictionary keeps the later value and a set takes the union`() {
        #expect(Laws.dictionary(key: "a", earlier: 1, later: 2))
        #expect(Laws.set([1, 2], [2, 3]))
        #expect(Laws.set([], [1]))
    }

    @Test(arguments: [("a", "b"), ("", "b"), ("a", ""), ("a\nb", "c")])
    func `strings join with a new line`(pair: (String, String)) {
        #expect(Laws.string(joining: pair.0, pair.1))
    }

    @Test
    func `optional and result builders pick the first success`() {
        #expect(Laws.optional(first: [nil, 1, 2]))
        #expect(Laws.optional(first: [Int?]([nil, nil])))
        #expect(Laws.optional(first: [Int?]()))
        let results: [Result<Int, Failed>] = [.failure(Failed(code: 1)), .success(2), .success(3)]
        let failures: [Result<Int, Failed>] = [.failure(Failed(code: 1)), .failure(Failed(code: 2))]
        #expect(Laws.result(first: results))
        #expect(Laws.result(first: failures))
        #expect(Laws.result(first: [Result<Int, Failed>]()))
        #expect(Laws.result(all: [Result<Int, Failed>.success(1), .success(2)]))
        #expect(Laws.result(all: results))
        #expect(Laws.result(all: failures))
        #expect(Laws.result(all: [Result<Int, Failed>]()))
    }

    @Test(arguments: [[], [true], [false], [true, true], [true, false], [false, false, true]])
    func `quantifiers count the true components`(values: [Bool]) {
        #expect(Laws.quantifiers(values))
    }

    @Test
    func `ranges, closed ranges and a bare bound`() {
        #expect(Laws.bound(3))
        #expect(Laws.range(0..<5, 3..<8))
        #expect(Laws.range(0..<5, 5..<8))
        #expect(Laws.range(0..<5, 0..<2))
        #expect(Laws.range(0..<5, 7..<9))
        #expect(Laws.range(0...5, 5...8))
        #expect(Laws.range(0...5, 6...8))
        #expect(Laws.range(0...5, 2...3))
    }

    @Test(arguments: [-1, 0, 2, 3, 9])
    func `element access never traps`(index: Int) {
        #expect(Laws.element([1, 2, 3], at: index))
        #expect(Laws.element("abc", at: "abc".endIndex))
        #expect(Laws.element("abc", at: "abc".startIndex))
    }

    @Test(arguments: [0..<2, 1..<3, 2..<4, 3..<3])
    func `elements in a range never trap`(range: Range<Int>) {
        #expect(Laws.elements([1, 2, 3], in: range))
    }

    @Test(arguments: [([1, 3], 0), ([3, 1, 1], 5), ([1, 2], 2), ([1, 2], 1), ([0], 0), ([4], 5), ([Int](), 3)])
    func `moved elements keep their order before the destination`(move: ([Int], Int)) {
        #expect(Laws.move(Array("abcde"), offsets: move.0, to: move.1))
    }

    @Test(arguments: [("world", "hello world"), ("", "abc"), ("x", "abc"), ("ab", "abab"), ("e\u{301}", "\u{e9}")])
    func `range of compares bytes and gives the first match`(pair: (String, String)) {
        #expect(Laws.range(of: pair.0, in: pair.1))
    }

    @Test
    func `the mean truncates and is nil for nothing`() {
        #expect(Laws.mean([1, 2, 4]))
        #expect(Laws.mean([Int]()))
        #expect(Laws.mean([1.0, 2.0, 4.0]))
        #expect(Laws.mean([Double]()))
    }

    @Test
    func `uniqued, inverted and the set algebra`() {
        #expect(Laws.uniqued([3, 1, 3, 2, 1]))
        #expect(Laws.inverted(["a": 1, "b": 1, "c": 2]))
        #expect(Laws.member([1, 2], member: 1, replacement: 5))
        #expect(Laws.member([1, 2], member: 3, replacement: 5))
    }

    @Test(arguments: ["URLRequest", "Request", "urlRequest", "URL", "", "a", "ABc"])
    func `the leading character or word changes case`(string: String) {
        #expect(Laws.leading(string))
    }

    @Test
    func `a unit draw is the top bits as a share of one`() {
        #expect(Laws.unit(Listed(values: [0])))
        #expect(Laws.unit(Listed(values: [.max])))
        #expect(Laws.unit(Listed(values: [0x0123_4567_89AB_CDEF])))
    }

    @Test(.timeLimit(.minutes(1)))
    func `a synchronous run is one isolated step`() async {
        #expect(await Laws.actor(Counter(), read: { $0.count }, write: { $0.set($1) }))
    }

    @Test(.timeLimit(.minutes(1)))
    func `a stream gives the elements and the error of its base`() async {
        #expect(await Laws.stream { Failing(count: 3) })
        #expect(
            await Laws.stream {
                AsyncStream<Int> { continuation in
                    continuation.yield(1)
                    continuation.yield(2)
                    continuation.finish()
                }
            }
        )
    }
}
