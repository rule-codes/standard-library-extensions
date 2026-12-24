public import _Concurrency

extension Swift.Task where Failure == Never {
    @inlinable
    @_disfavoredOverload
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
