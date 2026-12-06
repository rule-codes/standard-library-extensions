import Testing

@testable import Standard_Library_Extensions

enum `LazySequence Tests` {}

extension `LazySequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `LazySequence Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
