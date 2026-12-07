import Synchronization
public import _Concurrency

extension Swift.Task where Success == Never, Failure == Never {
    /// Waits until the current task is cancelled, then throws `CancellationError`. The wait is a continuation kept
    /// in the function's own frame, which the cancellation resumes.
    public static func never() async throws(_Concurrency::CancellationError) -> Never {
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
