import Testing

@testable import Standard_Library_Extensions

enum `KeyPath Tests` {}

extension `KeyPath Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `KeyPath Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
