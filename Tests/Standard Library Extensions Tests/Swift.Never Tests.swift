import Testing

@testable import Standard_Library_Extensions

enum `Never Tests` {}

extension `Never Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Never Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
