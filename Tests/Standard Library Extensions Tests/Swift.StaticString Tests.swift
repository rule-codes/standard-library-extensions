import Testing

@testable import Standard_Library_Extensions

enum `StaticString Tests` {}

extension `StaticString Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `StaticString Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
