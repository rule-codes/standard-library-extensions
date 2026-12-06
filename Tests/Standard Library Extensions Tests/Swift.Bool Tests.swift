import Testing

@testable import Standard_Library_Extensions

enum `Bool Tests` {}

extension `Bool Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Bool Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
