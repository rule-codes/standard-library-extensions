import Testing

@testable import Standard_Library_Extensions

enum `LazyMapSequence Tests` {}

extension `LazyMapSequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `LazyMapSequence Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
