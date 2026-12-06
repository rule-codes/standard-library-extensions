import Testing

@testable import Standard_Library_Extensions

enum `PartialRangeFrom Tests` {}

extension `PartialRangeFrom Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `PartialRangeFrom Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
