import Standard_Library_Extensions
import Testing

// A user's own shorthand with another result type than ours. Each must win over ours
// without an ambiguity; the file does not compile otherwise.
extension Sequence where Element: BinaryInteger {
    fileprivate func mean() -> Double { 0.5 }
}

extension String {
    fileprivate var lines: [Substring] { [] }
    fileprivate var words: [Substring] { [] }
}

extension StringProtocol {
    fileprivate func removing(prefix: some StringProtocol) -> SubSequence { self[startIndex...] }
}

extension Dictionary where Value: Hashable {
    fileprivate func inverted() -> [Value: [Key]] { [:] }
}

@Suite
struct `Namesake Tests` {
    @Test
    func `a user's own member wins over ours of the same name`() {
        let mean = [1].mean()
        let lines = "a\nb".lines
        let words = "a b".words
        let removed = "ab".removing(prefix: "a")
        let inverted = [1: 2].inverted()

        #expect(mean == 0.5)
        #expect(lines.isEmpty)
        #expect(words.isEmpty)
        #expect(removed == "ab")
        #expect(inverted.isEmpty)
    }
}
