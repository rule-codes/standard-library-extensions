import Testing

@testable import Standard_Library_Extensions

enum `ReversedCollection Tests` {}

extension `ReversedCollection Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ReversedCollection Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
