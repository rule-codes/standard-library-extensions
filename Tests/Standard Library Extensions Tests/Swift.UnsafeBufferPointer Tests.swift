import Testing

@testable import Standard_Library_Extensions

enum `UnsafeBufferPointer Tests` {}

extension `UnsafeBufferPointer Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `UnsafeBufferPointer Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
