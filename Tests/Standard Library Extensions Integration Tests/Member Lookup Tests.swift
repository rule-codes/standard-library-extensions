import Rival
import Standard_Library_Extensions
import Testing

@Suite
struct `Member Lookup Tests` {
    @Test
    func `clamped on a range is the standard library's`() {
        #expect((0..<9).clamped(to: 0..<4).flatMap { [$0, $0] } == [0, 0, 1, 1, 2, 2, 3, 3])
        #expect((0...9).clamped(to: 0...1).flatMap { [$0, $0] } == [0, 0, 1, 1])
    }

    @Test
    func `indexed is the caller's own`() {
        let pairs = ["a", "b"][1...].indexed()
        #expect(pairs.map(\.index) == [1])
        #expect(pairs.map(\.element) == ["b"])
    }

    @Test
    func `keyed is the caller's own`() {
        #expect(["one", "two"].keyed(by: \.count) == [3: "two"])
        #expect(["one", "three"].keyed { $0.count } == [3: "one", 5: "three"])
    }

    @Test
    func `trim with a trailing closure is the caller's own`() {
        var numbers = [0, 1, 0, 2, 0]
        numbers.trim { $0 == 0 }
        #expect(numbers == [1, 0, 2])
    }

    @Test
    func `partitioned with a trailing closure is the caller's own`() {
        let (odd, even) = [1, 2, 3].partitioned { $0.isMultiple(of: 2) }
        #expect(odd == [1, 3])
        #expect(even == [2])
    }

    @Test
    func `the package's own members are in sight`() {
        #expect((0..<9).overlap(4..<12) == 4..<9)
        #expect((0...9).overlap(4...12) == 4...9)
        #expect(["one"].dictionary(keyedBy: { $0.count }) == .success([3: "one"]))
    }
}
