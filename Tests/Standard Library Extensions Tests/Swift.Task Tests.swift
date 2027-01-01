import Standard_Library_Extensions_Test_Support
import Testing

@testable import Standard_Library_Extensions

enum `Task Tests` {}

extension `Task Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Task Tests`.Test.Unit {
    @Test(.hang)
    func `cancellableValue gives the task's value`() async {
        let task = Task { 5 }
        #expect(await task.cancellableValue == 5)
    }

    @Test(.hang)
    func `cancellableValue cancels the task when its waiter is cancelled`() async {
        let inner = Task<Bool, Never> {
            do {
                try await Task<Never, Never>.never()
            } catch {
                return true
            }
        }
        let outer = Task { await inner.cancellableValue }
        outer.cancel()
        #expect(await outer.value == true)
    }

    @Test(.hang)
    func `never throws at once in a task that is already cancelled`() async {
        let waiting = Task<Bool, Never> {
            unsafe withUnsafeCurrentTask { unsafe $0?.cancel() }
            do {
                try await Task<Never, Never>.never()
            } catch {
                return true
            }
        }
        #expect(await waiting.value == true)
    }

    @Test(.hang) @MainActor
    func `never throws when its task is cancelled while it waits`() async {
        let (begun, begin) = AsyncStream<Void>.makeStream()
        let waiting = Task<Bool, Never> { @MainActor in
            begin.yield()
            do {
                try await Task<Never, Never>.never()
            } catch {
                return true
            }
        }
        for await _ in begun { break }
        waiting.cancel()
        #expect(await waiting.value == true)
    }
}
