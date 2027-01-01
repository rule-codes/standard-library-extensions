#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Standard_Library_Extensions
    import Testing

    extension Allocations {
        @Test
        func `a criterion keeps its key`() {
            Self.record("Swift.Array.Criterion.ascending(_:)", expected: 0) {
                Benchmark.consume([Int].Criterion.ascending { $0 })
            }
            Self.record("Swift.Array.Criterion.descending(_:)", expected: 0) {
                Benchmark.consume([Int].Criterion.descending { $0 })
            }
        }

        @Test
        func `a sort by a criterion`() {
            let criterion = [Int].Criterion.descending { $0 }
            var values = Self.array.map { $0 }
            Self.record("Swift.MutableCollection.sort(by:_:)", expected: 0) {
                values.sort(by: criterion)
                Benchmark.consume(values[0])
            }
            Self.record("Swift.Sequence.sorted(by:_:)", expected: 1) {
                Benchmark.consume(Self.array.sorted(by: criterion))
            }
        }
    }
#endif
