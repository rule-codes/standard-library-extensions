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
    func `Interpolating at zero returns the value itself`() {
        #expect(2.0.interpolated(to: 10.0, at: 0) == 2.0)
        #expect((-3.5).interpolated(to: 4.0, at: 0) == -3.5)
    }

    @Test
    func `Interpolating at one returns the other value`() {
        #expect(2.0.interpolated(to: 10.0, at: 1) == 10.0)
        #expect((-4.0).interpolated(to: 4.0, at: 1) == 4.0)
    }

    @Test
    func `Interpolating at a share lies that share of the way`() {
        #expect(2.0.interpolated(to: 10.0, at: 0.25) == 4.0)
        #expect(10.0.interpolated(to: 2.0, at: 0.25) == 8.0)
        #expect(Float(0).interpolated(to: 8, at: 0.5) == 4)
    }

    @Test
    func `Interpolating past the ends continues the line`() {
        #expect(2.0.interpolated(to: 10.0, at: 1.5) == 14.0)
        #expect(2.0.interpolated(to: 10.0, at: -0.5) == -2.0)
    }
}
