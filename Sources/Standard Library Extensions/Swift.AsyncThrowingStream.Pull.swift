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
        while true {
            if var current = iterator.take() {
                defer {
                    iterator = current
                    if !waiting.isEmpty { waiting.removeFirst().resume() }
                }
                return try await current.next(isolation: self)
            }
            await withCheckedContinuation { waiting.append($0) }
        }
    }
}
