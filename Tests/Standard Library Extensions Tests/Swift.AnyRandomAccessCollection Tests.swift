import Testing

@testable import Standard_Library_Extensions

enum `AnyRandomAccessCollection Tests` {}

extension `AnyRandomAccessCollection Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `AnyRandomAccessCollection Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
