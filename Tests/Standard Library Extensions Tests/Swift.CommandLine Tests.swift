import Testing

@testable import Standard_Library_Extensions

enum `CommandLine Tests` {}

extension `CommandLine Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `CommandLine Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
