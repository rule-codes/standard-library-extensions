import Testing

@testable import Standard_Library_Extensions

enum `ContiguousArray Tests` {}

extension `ContiguousArray Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ContiguousArray Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
