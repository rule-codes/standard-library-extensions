import Testing

@testable import Standard_Library_Extensions

enum `ArraySlice Tests` {}

extension `ArraySlice Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ArraySlice Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}
