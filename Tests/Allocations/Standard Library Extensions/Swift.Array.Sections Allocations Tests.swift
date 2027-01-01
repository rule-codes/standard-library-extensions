#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Standard_Library_Extensions
    import Testing

    extension Allocations {
        @Test
        func `Swift.Array.Sections.init(sectioned:) of one name keeps elements and names`() {
            Self.record("Swift.Array.Sections.init(sectioned:)", expected: 2) {
                Benchmark.consume([Int].Sections<String>(sectioned: Self.rows))
            }
        }

        @Test
        func `a section and what is read from it`() {
            let section = Self.sections[0]
            Self.record("Swift.Array.Sections.Section.==(_:_:)", expected: 0) {
                Benchmark.consume(section == section)
            }
            Self.record("Swift.Array.Sections.Section.id", expected: 0) {
                Benchmark.consume(section.id)
            }
            Self.record("Swift.Array.Sections.Section.startIndex", expected: 0) {
                Benchmark.consume(section.startIndex)
            }
            Self.record("Swift.Array.Sections.Section.endIndex", expected: 0) {
                Benchmark.consume(section.endIndex)
            }
            Self.record("Swift.Array.Sections.Section.subscript(_:)", expected: 0) {
                Benchmark.consume(section[1])
            }
        }
    }
#endif
