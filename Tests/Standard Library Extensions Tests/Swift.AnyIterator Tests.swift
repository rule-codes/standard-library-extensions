import Testing

@testable import Standard_Library_Extensions

enum `AnyIterator Tests` {}

extension `AnyIterator Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `AnyIterator Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
