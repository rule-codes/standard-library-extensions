import Testing

@testable import Standard_Library_Extensions

enum `UnsafeRawPointer Tests` {}

extension `UnsafeRawPointer Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `UnsafeRawPointer Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
