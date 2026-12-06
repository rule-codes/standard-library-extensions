import Testing

@testable import Standard_Library_Extensions

enum `JoinedSequence Tests` {}

extension `JoinedSequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `JoinedSequence Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
