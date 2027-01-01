#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Standard_Library_Extensions_Span
    import Testing

    extension Allocations {
        private static let array = [1, 2, 3]

        @Testing::Test
        func `an element of a span makes no allocation`() {
            Self.record("Swift.Span.element(at:)", expected: 0) {
                Benchmark.consume(Self.array.span.element(at: 1))
            }
        }
    }
#endif
