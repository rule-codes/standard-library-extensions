import Testing

@testable import Standard_Library_Extensions

enum `LazyFilterSequence Tests` {}

extension `LazyFilterSequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `LazyFilterSequence Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
