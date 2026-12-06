import Testing

@testable import Standard_Library_Extensions

enum `LazyDropWhileSequence Tests` {}

extension `LazyDropWhileSequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `LazyDropWhileSequence Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
