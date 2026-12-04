public import _Concurrency

extension Swift.AsyncThrowingStream where Failure == any Swift.Error {
    public init<Base: AsyncSequence & Sendable>(_ base: Base) where Base.Element == Element, Element: Sendable {
        self.init { continuation in
            let task = Task {
                do {
                    for try await value in base {
                        if Task.isCancelled { break }
                        continuation.yield(value)
                    }
                    continuation.finish()
                } catch {
                    continuation.finish(throwing: error)
                }
            }
            continuation.onTermination = { _ in task.cancel() }
        }
    }
}
