import Standard_Library_Extensions
import Testing

@Suite
struct `Swift.Collection where Element is Equatable Tests` {
    @Test
    func `the first place a pattern stands is found`() {
        #expect([1, 2, 3, 2, 3].range(of: [2, 3]) == 1..<3)
        #expect([1, 2, 3].range(of: [3, 4]) == nil)
    }

    @Test
    func `a pattern that starts twice before it matches is found`() {
        #expect([1, 1, 1, 2].range(of: [1, 1, 2]) == 1..<4)
    }

    @Test
    func `an empty pattern stands at the start`() {
        #expect([1, 2].range(of: [Int]()) == 0..<0)
    }

    @Test
    func `A pattern that is not there is found nowhere, and an empty one at the start`() {
        #expect([1, 2].range(of: [3]) == nil)
        #expect([Int]().range(of: [1]) == nil)
        #expect([1, 2].range(of: []) == 0..<0)
        #expect([Int]().range(of: []) == 0..<0)
        #expect([1, 1, 2].range(of: [1, 2]) == 1..<3)
    }

    @Test
    func `a run of elements is contained where it stands whole`() {
        #expect("one, two".contains(", "))
        #expect(!"one,two".contains(", "))
        #expect([1, 2, 3].contains([2, 3]))
    }

    @Test
    func `a collection is split at a run of elements`() {
        #expect("a, b, , c".split(separator: ", ") == ["a", "b", "c"])
        #expect("a--b----c".split(separator: "--") == ["a", "b", "c"])
        #expect("a--b----c".split(separator: "--", omittingEmptySubsequences: false) == ["a", "b", "", "c"])
        #expect("a--b----c".split(separator: "--", maxSplits: 1) == ["a", "b----c"])
        #expect("ab".split(separator: "" as String, omittingEmptySubsequences: false) == ["", "a", "b", ""])
        #expect("".split(separator: "" as String, omittingEmptySubsequences: false) == [""])
    }

    @Test
    func `the suffixes after a separator are the rest after each of its places`() {
        #expect("Source.Swift.Plan".suffixes(after: ".") == ["Swift.Plan", "Plan"])
        #expect("Plan".suffixes(after: ".").isEmpty)
        #expect("a.".suffixes(after: ".") == [""])
        #expect([1, 0, 2, 0, 3].suffixes(after: 0).map(Array.init) == [[2, 0, 3], [3]])
    }
}
