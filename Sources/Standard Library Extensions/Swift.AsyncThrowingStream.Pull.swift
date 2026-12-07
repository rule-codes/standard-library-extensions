public import _Concurrency

extension Swift.AsyncThrowingStream where Failure == any Swift.Error {
    // swift-linter:disable:next unchecked sendable without reason
    // REASON: the iterator a stream reads from; an unfolding stream calls `next()` once at a time, so it is never
    // used by two at once.
    final class Pull<Base: AsyncSequence & Sendable>: @unchecked Sendable where Base.Element == Element {
        var iterator: Base.AsyncIterator

        init(_ base: Base) {
            self.iterator = base.makeAsyncIterator()
        }
    }
}

extension Swift.AsyncThrowingStream.Pull {
    /// The next element of the sequence, or nil at its end.
    func next() async throws(Base.Failure) -> Element? {
        try await iterator.next(isolation: nil)
    }
}
