import Standard_Library_Extensions_Test_Support
import Testing

@testable import Standard_Library_Extensions

@Test(.hang)
func `unqualified cancellation handler remains unambiguous`() async {
    let value = await withTaskCancellationHandler {
        42
    } onCancel: {
    }

    #expect(value == 42)
}
