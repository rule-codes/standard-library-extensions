import Testing

@testable import Standard_Library_Extensions

enum `OpaquePointer Tests` {}

extension `OpaquePointer Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `OpaquePointer Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
