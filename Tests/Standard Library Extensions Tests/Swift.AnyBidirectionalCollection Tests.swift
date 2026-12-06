import Testing

@testable import Standard_Library_Extensions

enum `AnyBidirectionalCollection Tests` {}

extension `AnyBidirectionalCollection Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `AnyBidirectionalCollection Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
