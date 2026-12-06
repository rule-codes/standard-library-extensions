import Testing

@testable import Standard_Library_Extensions

enum `UnsafePointer Tests` {}

extension `UnsafePointer Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `UnsafePointer Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
