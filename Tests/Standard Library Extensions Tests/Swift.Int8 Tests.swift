import Testing

@testable import Standard_Library_Extensions

enum `Int8 Tests` {}

extension `Int8 Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Int8 Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
