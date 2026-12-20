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
