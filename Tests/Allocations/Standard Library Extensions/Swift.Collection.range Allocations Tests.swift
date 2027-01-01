#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Standard_Library_Extensions
    import Testing

    extension Allocations {
        @Test
        func `a search and a read in an array make no allocation`() {
            Self.record("Swift.Collection.range(of:)", expected: 0) {
                Benchmark.consume(Self.array.range(of: Self.array))
            }
            Self.record("Swift.Array.integer(littleEndian:at:)", expected: 0) {
                Benchmark.consume(Self.bytes.integer(littleEndian: UInt32.self, at: 0))
            }
        }

        @Test
        func `a zero-terminated string is one allocation`() {
            Self.record("Swift.Array.string(zeroTerminatedAt:)", expected: 1) {
                Benchmark.consume(Self.bytes.string(zeroTerminatedAt: 0))
            }
        }
    }
#endif
