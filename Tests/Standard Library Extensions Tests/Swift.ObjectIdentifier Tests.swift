import Testing

@testable import Standard_Library_Extensions

enum `ObjectIdentifier Tests` {}

extension `ObjectIdentifier Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ObjectIdentifier Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
