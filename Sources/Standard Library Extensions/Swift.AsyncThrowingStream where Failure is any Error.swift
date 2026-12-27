public import _Concurrency

extension Swift.AsyncThrowingStream where Failure == any Swift.Error {
    @inlinable
    public init<Base: AsyncSequence & Sendable>(_ base: Base) where Base.Element == Element, Element: Sendable {
        let pull = Pull(base)
        self.init(unfolding: { try await pull.next() })
    }
}
