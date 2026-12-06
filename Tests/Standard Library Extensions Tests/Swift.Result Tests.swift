import Testing

@testable import Standard_Library_Extensions

enum `Result Tests` {}

extension `Result Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Result Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
