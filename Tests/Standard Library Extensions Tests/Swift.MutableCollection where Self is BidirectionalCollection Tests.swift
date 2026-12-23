import Standard_Library_Extensions
import Testing

@Suite
struct `Swift.MutableCollection where Self is BidirectionalCollection Tests` {
    @Test(arguments: [0, 1, 6, 13])
    func `Reversing a subrange matches reversing its elements`(length: Int) {
        let array = Array(0..<length)
        for low in 0...length {
            for high in low...length {
                var reversed = array
                reversed.reverse(in: low..<high)
                var expected = array
                expected.replaceSubrange(low..<high, with: array[low..<high].reversed())
                #expect(reversed == expected)
            }
        }
    }
}
