public import _Concurrency

extension Swift.AsyncThrowingStream where Failure == any Swift.Error {
    /// The elements of `base`, each read from it when the stream is asked for one: no task runs ahead of the reader.
    public init<Base: AsyncSequence & Sendable>(_ base: Base) where Base.Element == Element, Element: Sendable {
        let pull = Pull(base)
        self.init(unfolding: { try await pull.next() })
    }
}
