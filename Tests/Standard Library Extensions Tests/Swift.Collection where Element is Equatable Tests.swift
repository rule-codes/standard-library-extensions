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
}
