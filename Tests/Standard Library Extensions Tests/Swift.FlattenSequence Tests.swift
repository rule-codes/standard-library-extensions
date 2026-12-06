import Testing

@testable import Standard_Library_Extensions

enum `FlattenSequence Tests` {}

extension `FlattenSequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `FlattenSequence Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
