import Testing

@testable import Standard_Library_Extensions

enum `EnumeratedSequence Tests` {}

extension `EnumeratedSequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `EnumeratedSequence Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
