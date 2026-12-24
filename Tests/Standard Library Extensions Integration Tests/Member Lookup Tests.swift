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
    func `the package's own members are in sight`() {
        #expect((0..<9).overlap(4..<12) == 4..<9)
        #expect((0...9).overlap(4...12) == 4...9)
        #expect(["one"].dictionary(keyedBy: { $0.count }) == .success([3: "one"]))
    }
}
