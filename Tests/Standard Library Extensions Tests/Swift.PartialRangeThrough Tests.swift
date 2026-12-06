import Testing

@testable import Standard_Library_Extensions

enum `PartialRangeThrough Tests` {}

extension `PartialRangeThrough Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `PartialRangeThrough Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
