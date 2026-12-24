import Testing

@testable import Standard_Library_Extensions

enum `ClosedRange Tests` {}

extension `ClosedRange Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ClosedRange Tests`.Test.Unit {
    @Test
    func `overlap with intersecting ranges returns intersection`() {
        let a = 0...10
        let b = 5...15
        let result = a.overlap(b)

        #expect(result == 5...10)
    }

    @Test(arguments: [
        (0...4, 5...10),
        (0...5, 10...15),
        (10...20, 0...4),
    ])
    func `overlap with non-overlapping ranges returns nil`(
        ranges: (ClosedRange<Int>, ClosedRange<Int>)
    ) {
        let result = ranges.0.overlap(ranges.1)
        #expect(result == nil)
    }

    @Test
    func `overlap at boundary point returns single point range`() {
        let a = 0...5
        let b = 5...10
        let result = a.overlap(b)

        #expect(result == 5...5)
    }

    @Test
    func `overlap is commutative`() {
        let a = 3...12
        let b = 7...20

        #expect(a.overlap(b) == b.overlap(a))
    }

    @Test
    func `clamped is the standard library's and gives a range`() {
        let doubled = (0...9).clamped(to: 0...4).flatMap { [$0, $0] }
        #expect(doubled.count == 10)
    }
}
