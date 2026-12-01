public import _Concurrency

extension Swift.Task where Success == Never, Failure == Never {
    public static func never() async throws(_Concurrency::CancellationError) -> Never {
        let unending = AsyncStream<Never> { _ in }
        for await _ in unending {}
        throw _Concurrency::CancellationError()
    }
}
