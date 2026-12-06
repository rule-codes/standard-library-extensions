import Testing

@testable import Standard_Library_Extensions

enum `Double Tests` {}

extension `Double Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Double Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
