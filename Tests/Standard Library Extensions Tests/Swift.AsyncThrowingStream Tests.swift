import Testing

@testable import Standard_Library_Extensions

enum `AsyncThrowingStream Tests` {}

extension `AsyncThrowingStream Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `AsyncThrowingStream Tests`.Test.Unit {
    @Test(.timeLimit(.minutes(1)))
    func `A stream over a sequence yields its elements in order`() async throws {
        let base = AsyncStream<Int> { continuation in
            for element in [1, 2, 3] { continuation.yield(element) }
            continuation.finish()
        }
        var collected: [Int] = []
        for try await element in AsyncThrowingStream(base) {
            collected.append(element)
        }
        #expect(collected == [1, 2, 3])
    }

    @Test(.timeLimit(.minutes(1)))
    func `A stream passes on the error its base throws`() async {
        struct Failure: Swift.Error, Equatable {}
        let base = AsyncThrowingStream<Int, any Swift.Error> { continuation in
            continuation.yield(1)
            continuation.finish(throwing: Failure())
        }
        var collected: [Int] = []
        await #expect(throws: Failure.self) {
            for try await element in AsyncThrowingStream(base) {
                collected.append(element)
            }
        }
        #expect(collected == [1])
    }
}

@concurrent private func leaveTheCaller() async {}

private struct Counting: AsyncSequence {
    struct AsyncIterator: AsyncIteratorProtocol {
        let count: Int
        var position = 0

        mutating func next() async -> Int? {
            let current = position
            await leaveTheCaller()
            position = current + 1
            return current < count ? current : nil
        }
    }

    let count: Int

    func makeAsyncIterator() -> AsyncIterator { AsyncIterator(count: count) }
}

extension `AsyncThrowingStream Tests`.Test.Unit {
    @Test(.timeLimit(.minutes(1)))
    func `Several readers of one stream get each element once`() async throws {
        let count = 2000
        let stream = AsyncThrowingStream(Counting(count: count))
        let read = try await withThrowingTaskGroup(of: [Int].self) { group in
            for _ in 0..<4 {
                group.addTask {
                    var elements: [Int] = []
                    for try await element in stream { elements.append(element) }
                    return elements
                }
            }
            return try await group.reduce(into: []) { $0 += $1 }
        }
        #expect(read.sorted() == Array(0..<count))
    }

    @Test(.timeLimit(.minutes(1)))
    func `A reader that waits for another gets the next element`() async throws {
        let (base, continuation) = AsyncStream.makeStream(of: Int.self)
        let stream = AsyncThrowingStream(base)
        let readers = (0..<2).map { _ in
            Task.immediate { () async throws -> Int? in
                var iterator = stream.makeAsyncIterator()
                return try await iterator.next()
            }
        }
        continuation.yield(1)
        continuation.yield(2)
        var read: [Int?] = []
        for reader in readers { read.append(try await reader.value) }
        #expect(Set(read) == [1, 2])
    }
}
