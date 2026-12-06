import Testing

@testable import Standard_Library_Extensions

enum `FloatingPoint Tests` {}

extension `FloatingPoint Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `FloatingPoint Tests`.Test.Unit {
    @Test
    func `isApproximatelyEqual detects floating point equality within tolerance`() {
        let a = 0.1 + 0.2
        let b = 0.3

        #expect(a.isApproximatelyEqual(to: b, tolerance: 0.0001))
    }

    @Test(arguments: [
        (1.0, 1.001, 0.01, true),
        (1.0, 1.1, 0.01, false),
        (0.0, 0.0, 0.0, true),
        (1.5, 1.500001, 0.00001, true),
    ])
    func `isApproximatelyEqual with various tolerances`(testCase: (Double, Double, Double, Bool)) {
        let (a, b, tolerance, expected) = testCase
        #expect(a.isApproximatelyEqual(to: b, tolerance: tolerance) == expected)
    }

    @Test
    func `isApproximatelyEqual is symmetric`() {
        let a = 1.000001
        let b = 1.0
        let tolerance = 0.0001

        #expect(
            a.isApproximatelyEqual(to: b, tolerance: tolerance)
                == b.isApproximatelyEqual(to: a, tolerance: tolerance)
        )
    }

    @Test(arguments: [
        (0.0, 10.0, 0.0, 0.0),
        (0.0, 10.0, 1.0, 10.0),
        (0.0, 10.0, 0.5, 5.0),
        (0.0, 10.0, 0.25, 2.5),
        (0.0, 10.0, 0.75, 7.5),
    ])
    func `lerp interpolates correctly`(testCase: (Double, Double, Double, Double)) {
        let (start, end, t, expected) = testCase
        #expect(start.lerp(to: end, t: t) == expected)
    }

    @Test
    func `lerp with negative values`() {
        let result = (-10.0).lerp(to: 10.0, t: 0.5)
        #expect(result == 0.0)
    }

    @Test
    func `lerp extrapolation beyond bounds`() {
        let start = 0.0
        let end = 10.0

        #expect(start.lerp(to: end, t: 1.5) == 15.0)
        #expect(start.lerp(to: end, t: -0.5) == -5.0)
    }

    @Test
    func `lerp is continuous`() {
        let start = 0.0
        let end = 100.0

        let t1 = 0.5
        let t2 = 0.50001
        let result1 = start.lerp(to: end, t: t1)
        let result2 = start.lerp(to: end, t: t2)

        #expect(abs(result2 - result1) < 0.01)
    }
}

extension `FloatingPoint Tests`.Test.Unit {
    @Test
    func `Float inherits isApproximatelyEqual`() {
        let a: Float = 0.1 + 0.2
        let b: Float = 0.3

        #expect(a.isApproximatelyEqual(to: b, tolerance: 0.0001))
    }

    @Test
    func `Float inherits lerp`() {
        let start: Float = 0.0
        let end: Float = 10.0
        let result = start.lerp(to: end, t: 0.5)

        #expect(result == 5.0)
    }
}

extension `FloatingPoint Tests`.Test.Unit {
    @Test
    func `Double inherits isApproximatelyEqual`() {
        let a: Double = 0.1 + 0.2
        let b: Double = 0.3

        #expect(a.isApproximatelyEqual(to: b, tolerance: 0.0001))
    }

    @Test
    func `Double inherits lerp`() {
        let start: Double = 0.0
        let end: Double = 10.0
        let result = start.lerp(to: end, t: 0.5)

        #expect(result == 5.0)
    }
}
