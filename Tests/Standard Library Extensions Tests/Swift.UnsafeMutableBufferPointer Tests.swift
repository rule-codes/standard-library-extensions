import Testing

@testable import Standard_Library_Extensions

enum `UnsafeMutableBufferPointer Tests` {}

extension `UnsafeMutableBufferPointer Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `UnsafeMutableBufferPointer Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
