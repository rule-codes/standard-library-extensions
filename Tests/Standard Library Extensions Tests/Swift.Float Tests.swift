import Testing

@testable import Standard_Library_Extensions

enum `Float Tests` {}

extension `Float Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Float Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
