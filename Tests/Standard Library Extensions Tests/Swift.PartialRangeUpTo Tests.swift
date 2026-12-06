import Testing

@testable import Standard_Library_Extensions

enum `PartialRangeUpTo Tests` {}

extension `PartialRangeUpTo Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `PartialRangeUpTo Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
