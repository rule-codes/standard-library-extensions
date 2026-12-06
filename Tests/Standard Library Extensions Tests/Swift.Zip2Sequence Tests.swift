import Testing

@testable import Standard_Library_Extensions

enum `Zip2Sequence Tests` {}

extension `Zip2Sequence Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Zip2Sequence Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
