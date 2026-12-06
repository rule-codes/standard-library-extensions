import Testing

@testable import Standard_Library_Extensions

enum `UnsafeMutablePointer Tests` {}

extension `UnsafeMutablePointer Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `UnsafeMutablePointer Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
