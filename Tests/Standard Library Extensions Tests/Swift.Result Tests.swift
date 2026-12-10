import Testing

@testable import Standard_Library_Extensions

enum `Result Tests` {}

extension `Result Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Result Tests`.Test.Unit {
    struct Failed: Swift.Error, Equatable {
        let code: Int
    }

    struct Other: Swift.Error, Equatable {}

    static let success: Result<Int, Failed> = .success(2)
    static let failure: Result<Int, Failed> = .failure(Failed(code: 7))

    @Test
    func `success and failure read the case they name`() {
        #expect(Self.success.success == 2)
        #expect(Self.success.failure == nil)
        #expect(Self.failure.success == nil)
        #expect(Self.failure.failure == Failed(code: 7))
    }

    @Test
    func `zip pairs two successes and keeps the first failure`() {
        let other: Result<String, Failed> = .success("a")
        let failed: Result<String, Failed> = .failure(Failed(code: 9))
        #expect(Self.success.zip(other).success.map { $0.0 == 2 && $0.1 == "a" } == true)
        #expect(Self.failure.zip(failed).failure == Failed(code: 7))
        #expect(Self.success.zip(failed).failure == Failed(code: 9))
        #expect(Self.success.zip(other) { "\($0)\($1)" }.success == "2a")
    }

    @Test
    func `first of a block that may give nothing`() {
        let skipped = Bool.random() && false
        let nothing: Result<Int, Failed>? = Result<Int, Failed>.first {
            if skipped { 1 }
        }
        #expect(nothing == nil)
        let something: Result<Int, Failed>? = Result<Int, Failed>.first {
            if !skipped { 1 }
        }
        #expect(something?.success == 1)
    }

    @Test
    func `a bare first component of a result builder`() {
        #expect(Result<Int, Failed>.Builder.First.buildPartialBlock(first: ()) == nil)
        #expect(Result<Int, Failed>.Builder.All.buildPartialBlock(first: ()).success == [])
    }
}
