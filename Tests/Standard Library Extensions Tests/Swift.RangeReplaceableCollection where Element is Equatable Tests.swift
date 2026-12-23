import Testing

import Standard_Library_Extensions

@Suite
struct `Swift.RangeReplaceableCollection where Element is Equatable Tests` {
    @Test
    func `each place a pattern stands is replaced`() {
        #expect([1, 2, 3, 2].replacing([2], with: [7, 8]) == [1, 7, 8, 3, 7, 8])
        #expect("it's".replacing("'", with: "\\'") == "it\\'s")
    }

    @Test
    func `matches do not overlap`() {
        #expect("aaa".replacing("aa", with: "b") == "ba")
    }

    @Test
    func `an empty pattern stands between all elements and at both ends`() {
        #expect("ab".replacing("", with: "-") == "-a-b-")
    }
}
