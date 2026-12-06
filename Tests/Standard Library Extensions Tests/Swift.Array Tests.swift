import Testing

@testable import Standard_Library_Extensions

enum `Array Tests` {}

extension `Array Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Array Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
