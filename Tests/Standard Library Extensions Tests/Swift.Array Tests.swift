import Testing

@testable import Standard_Library_Extensions

enum `Array Tests` {}

extension `Array Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Array Tests`.Test.Unit {
    @Test
    func `Placeholder test`() {

    }
}

extension `Array Tests`.Test.Unit {
    @Test
    func `uniqued keeps each element the first time it appears`() {
        #expect([3, 1, 3, 2, 1, 4].uniqued() == [3, 1, 2, 4])
        #expect([Int]().uniqued() == [])
        #expect(["a"].uniqued() == ["a"])
        let many = (0..<1000).map { $0 % 37 }
        #expect(many.uniqued() == Array(0..<37))
        #expect("mississippi".uniqued() == "misp")
    }
}
