import Standard_Library_Extensions
import Testing

@Suite
struct `Swift.Sequence where Element is Comparable Tests` {
    @Test
    func `Comparable elements need no order`() {
        let numbers = [3, 1, 2, 1]
        #expect(numbers.extremes()?.min == 1)
        #expect(numbers.extremes()?.max == 3)
    }
}
