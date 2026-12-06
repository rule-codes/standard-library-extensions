import Testing

@testable import Standard_Library_Extensions

enum `AnyCollection Tests` {}

extension `AnyCollection Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `AnyCollection Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
