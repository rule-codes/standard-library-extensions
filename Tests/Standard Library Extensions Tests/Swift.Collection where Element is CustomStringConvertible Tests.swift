import Standard_Library_Extensions
import Testing

@Suite
struct `Swift.Collection where Element is CustomStringConvertible Tests` {
    private struct Word: CustomStringConvertible {
        let description: String
    }

    @Test
    func `the descriptions stand in order with the separator between them`() {
        #expect([Word(description: "a"), Word(description: "bc")].joined(separator: ".") == "a.bc")
        #expect([1, 2, 3].joined(separator: ", ") == "1, 2, 3")
    }

    @Test
    func `one element or none takes no separator`() {
        #expect([Word(description: "a")].joined(separator: ".") == "a")
        #expect([Word]().joined(separator: ".").isEmpty)
    }

    @Test
    func `an empty description keeps its place`() {
        #expect([Word(description: ""), Word(description: "a")].joined(separator: ".") == ".a")
    }

    @Test
    func `strings are still joined by the standard library`() {
        #expect(["a", "b"].joined(separator: "/") == "a/b")
        #expect(["a", "b"].joined() == "ab")
    }
}
