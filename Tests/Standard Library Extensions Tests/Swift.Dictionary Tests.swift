import Testing

@testable import Standard_Library_Extensions

enum `Dictionary Tests` {}

extension `Dictionary Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Dictionary Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
