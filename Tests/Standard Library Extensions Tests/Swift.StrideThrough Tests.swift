import Testing

@testable import Standard_Library_Extensions

enum `StrideThrough Tests` {}

extension `StrideThrough Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `StrideThrough Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
