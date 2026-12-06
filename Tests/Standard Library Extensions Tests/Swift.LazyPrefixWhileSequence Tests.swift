import Testing

@testable import Standard_Library_Extensions

enum `LazyPrefixWhileSequence Tests` {}

extension `LazyPrefixWhileSequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `LazyPrefixWhileSequence Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
