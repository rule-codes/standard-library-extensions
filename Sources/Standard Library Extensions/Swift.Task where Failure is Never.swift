public import _Concurrency

extension Swift.Task where Failure == Never {
    @inlinable
    // swift-linter:disable:next compound identifier
    // REASON: Point-Free's swift-concurrency-extras names this Task.cancellableValue; callers keep that name.
    public var cancellableValue: Success {
        get async {
            await withTaskCancellationHandler {
                await value
            } onCancel: {
                cancel()
            }
        }
    }
}
