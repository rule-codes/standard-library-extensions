#if !hasFeature(Embedded)
    import Synchronization
    public import _Concurrency

    extension Swift.Task where Success == Never, Failure == Never {
        public static func never() async throws(_Concurrency::CancellationError) -> Never {
            // swift-linter:disable:next lock without reason
            // REASON: the cancellation handler runs synchronously and can race the continuation's store; the lock
            // makes the store and the check for cancellation one step, so the continuation resumes exactly once.
            let waiting = unsafe Mutex<UnsafeContinuation<Void, Never>?>(nil)
            await withTaskCancellationHandler {
                unsafe await withUnsafeContinuation { continuation in
                    let cancelled = unsafe waiting.withLock { slot in
                        guard !Task<Never, Never>.isCancelled else { return true }
                        unsafe slot = continuation
                        return false
                    }
                    if cancelled { unsafe continuation.resume() }
                }
            } onCancel: {
                unsafe waiting.withLock { unsafe $0.take() }?.resume()
            }
            throw _Concurrency::CancellationError()
        }
    }
#endif
