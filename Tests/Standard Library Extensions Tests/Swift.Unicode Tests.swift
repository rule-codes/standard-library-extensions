import Testing

@testable import Standard_Library_Extensions

enum `Unicode Tests` {}

extension `Unicode Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Unicode Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
