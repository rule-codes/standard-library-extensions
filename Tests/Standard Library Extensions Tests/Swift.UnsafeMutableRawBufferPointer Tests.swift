import Testing

@testable import Standard_Library_Extensions

enum `UnsafeMutableRawBufferPointer Tests` {}

extension `UnsafeMutableRawBufferPointer Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `UnsafeMutableRawBufferPointer Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
