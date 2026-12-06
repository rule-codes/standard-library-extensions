import Testing

@testable import Standard_Library_Extensions

enum `Repeated Tests` {}

extension `Repeated Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Repeated Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
