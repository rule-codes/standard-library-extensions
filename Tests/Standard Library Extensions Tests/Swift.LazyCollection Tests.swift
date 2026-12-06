import Testing

@testable import Standard_Library_Extensions

enum `LazyCollection Tests` {}

extension `LazyCollection Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `LazyCollection Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
