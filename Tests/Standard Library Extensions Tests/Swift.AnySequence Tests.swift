import Testing

@testable import Standard_Library_Extensions

enum `AnySequence Tests` {}

extension `AnySequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `AnySequence Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
