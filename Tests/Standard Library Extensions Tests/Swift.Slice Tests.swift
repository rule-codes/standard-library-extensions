import Testing

@testable import Standard_Library_Extensions

enum `Slice Tests` {}

extension `Slice Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Slice Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
