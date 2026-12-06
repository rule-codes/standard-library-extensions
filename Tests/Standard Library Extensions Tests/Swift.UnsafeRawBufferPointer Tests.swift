import Testing

@testable import Standard_Library_Extensions

enum `UnsafeRawBufferPointer Tests` {}

extension `UnsafeRawBufferPointer Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `UnsafeRawBufferPointer Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
