public import _Concurrency

extension Swift.AsyncThrowingStream where Failure == any Swift.Error {
    @usableFromInline
    actor Pull<Base: AsyncSequence & Sendable> where Base.Element == Element, Element: Swift.Sendable {
        @usableFromInline var iterator: Base.AsyncIterator?
        @usableFromInline var waiting: [CheckedContinuation<Void, Never>] = []

        @inlinable
        init(_ base: Base) {
            iterator = base.makeAsyncIterator()
        }
    }
}

extension Swift.AsyncThrowingStream.Pull {
    @inlinable
    func next() async throws(Base.Failure) -> Element? {
        guard var current = iterator.take() else {
            await withCheckedContinuation { waiting.append($0) }
            return try await next()
        }
        defer { release(current) }
        return try await current.next(isolation: self)
    }

    @inlinable
    func release(_ current: Base.AsyncIterator) {
        iterator = current
        if !waiting.isEmpty { waiting.removeFirst().resume() }
    }
}
