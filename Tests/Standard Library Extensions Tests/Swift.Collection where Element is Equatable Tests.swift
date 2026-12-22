import Standard_Library_Extensions
import Testing

@Suite
struct `Swift.Collection where Element is Equatable Tests` {
    @Test(arguments: [
        ("", "", 0),
        ("", "abc", 3),
        ("abc", "", 3),
        ("abc", "abc", 0),
        ("kitten", "sitting", 3),
        ("sitting", "kitten", 3),
        ("buld", "build", 1),
        ("cafe", "café", 1),
        ("é", "e\u{301}", 0),
    ])
    func `The Levenshtein distance counts insertions, deletions and substitutions`(
        source: String,
        target: String,
        distance: Int
    ) {
        #expect(source.distance(levenshtein: target) == distance)
    }

    @Test
    func `The Levenshtein distance takes any collection of the same element`() {
        #expect([1, 2, 3].distance(levenshtein: [1, 3]) == 1)
        #expect([1, 2, 3][1...].distance(levenshtein: 2...3) == 0)
    }
}
