import Testing

@testable import Standard_Library_Extensions

enum `StrideTo Tests` {}

extension `StrideTo Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `StrideTo Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
