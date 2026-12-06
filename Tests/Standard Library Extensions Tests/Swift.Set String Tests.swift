import Testing

@testable import Standard_Library_Extensions

enum `Set String Tests` {}

extension `Set String Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Set String Tests`.Test.Unit {
    @Test(arguments: [
        "associatedtype", "deinit", "rethrows", "precedencegroup", "Any",
        "await", "class", "func", "self", "Self", "throws", "while",
    ])
    func `escape wraps a reserved word in backticks`(keyword: String) {
        #expect(Set<String>.swift.escape(keyword) == "`\(keyword)`")
    }

    @Test(arguments: ["name", "value", "keywords", "Int", "_value"])
    func `escape leaves an ordinary identifier unchanged`(identifier: String) {
        #expect(Set<String>.swift.escape(identifier) == identifier)
    }
}
