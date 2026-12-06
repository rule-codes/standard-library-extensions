import Testing

@testable import Standard_Library_Extensions

enum `UInt Tests` {}

extension `UInt Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `UInt Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
