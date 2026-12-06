import Testing

@testable import Standard_Library_Extensions

enum `AnyHashable Tests` {}

extension `AnyHashable Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `AnyHashable Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
