import Standard_Library_Extensions_Test_Support
import Testing

@Suite struct `Testing.ConditionTrait+optimized Tests` {

    @Test(.hang) func `the condition of optimized holds in an optimized build alone`() async throws {
        let holds = try await ConditionTrait.optimized.evaluate()
        #expect(holds == !_isDebugAssertConfiguration())
    }

    @Test(.optimized) func `a test with optimized runs in an optimized build alone`() {
        #expect(!_isDebugAssertConfiguration())
    }
}
