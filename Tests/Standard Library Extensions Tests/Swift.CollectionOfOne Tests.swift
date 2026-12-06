import Testing

@testable import Standard_Library_Extensions

enum `CollectionOfOne Tests` {}

extension `CollectionOfOne Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `CollectionOfOne Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
