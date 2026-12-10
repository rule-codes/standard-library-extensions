import Testing

@testable import Standard_Library_Extensions

enum `Optional Tests` {}

extension `Optional Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Optional Tests`.Test.Unit {
    struct Missing: Swift.Error, Equatable {}

    @Test
    func `unwrap gives the value or throws the error`() throws {
        let present: Int? = 1
        let absent: Int? = nil
        #expect(try present.unwrap(or: Missing()) == 1)
        #expect(throws: Missing()) { try absent.unwrap(or: Missing()) }
    }

    @Test
    func `apply needs both a value and a transform`() {
        let present: Int? = 2
        let absent: Int? = nil
        let double: ((Int) -> Int)? = { $0 * 2 }
        #expect(present.apply(double) == 4)
        #expect(absent.apply(double) == nil)
        #expect(present.apply(nil as ((Int) -> Int)?) == nil)
    }

    @Test
    func `zip pairs two values and is nil when either is`() {
        let one: Int? = 1
        let none: String? = nil
        #expect(one.zip("a").map { $0.0 == 1 && $0.1 == "a" } == true)
        #expect(one.zip(none) == nil)
        #expect((nil as Int?).zip("a") == nil)
    }
}
