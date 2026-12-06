import Testing

@testable import Standard_Library_Extensions

enum `UnsafeMutableRawPointer Tests` {}

extension `UnsafeMutableRawPointer Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `UnsafeMutableRawPointer Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
