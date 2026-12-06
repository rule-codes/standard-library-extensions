import Testing

@testable import Standard_Library_Extensions

enum `EmptyCollection Tests` {}

extension `EmptyCollection Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `EmptyCollection Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
