import Testing

@testable import Standard_Library_Extensions

enum `Unmanaged Tests` {}

extension `Unmanaged Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Unmanaged Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
