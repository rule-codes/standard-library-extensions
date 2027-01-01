#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Standard_Library_Extensions
    import Testing

    extension Allocations {
        static func record(_ call: String, expected: UInt, past baseline: () -> Void, counting body: () -> Void) {
            Self.report(call, expected: expected, count: Self.calls(call, body, idle: baseline))
        }

        struct Item: Identifiable {
            let id: Int
        }

        static let array = [1, 2, 3]
        static let set: Set<Int> = [1, 2]
        static let items = [Item(id: 1), Item(id: 2)]
        static let finished: Task<Int, Never> = Task.immediate { 1 }
        static let counter = Counter()
        static let stream = AsyncStream<Int> { $0.finish() }

        static let one: Set<Int> = [1]
        static let sections = [Int].Sections<String>(elements: [1, 2], sectionName: "All")
        static let rows = [(1, "All"), (2, "All")]
        static let bytes = [UInt8]("a string too long to be stored inline".utf8) + [0]

        static func trimmed<C: Swift.Collection>(_ collection: C) -> C.SubSequence where C.Element == Int {
            collection.trimming(Self.one)
        }

        static func trimmed<C: Swift.Collection>(where collection: C) -> C.SubSequence where C.Element == Int {
            collection.trimming { $0 == 1 }
        }

        @Test
        func `Swift.Actor.run(_:), its synchronous and its async form`() {
            Self.record(
                "Swift.Actor.run(_: (isolated Swift.Actor) throws(Failure) -> sending R)",
                expected: 0,
                past: { Benchmark.consume(Task.immediate { await Self.counter.one() }) },
                counting: { Benchmark.consume(Task.immediate { await Self.counter.ran() }) }
            )
            Self.record(
                "Swift.Actor.run(_: (isolated Swift.Actor) async throws(Failure) -> sending R)",
                expected: 0,
                past: { Benchmark.consume(Task.immediate { 1 }) },
                counting: { Benchmark.consume(Task.immediate { await Self.counter.run { _ async in 1 } }) }
            )
        }

        @Test
        func `Swift.MutableCollection.rotate(in:to:) that moves nothing`() {
            let numbers = [1, 2, 3]
            Self.record(
                "Swift.MutableCollection.rotate(in:to:) of shared storage that moves nothing",
                expected: 0,
                past: { Benchmark.consume(numbers) },
                counting: {
                    var copy = numbers
                    Benchmark.consume(copy.rotate(in: copy.startIndex..<copy.endIndex, to: copy.endIndex))
                    Benchmark.consume(copy)
                }
            )
        }

        @Test
        func `Swift.Task.never()`() {
            Self.record(
                "Swift.Task.never()",
                expected: 0,
                past: { Benchmark.consume(Task.immediate { withUnsafeCurrentTask { unsafe $0?.cancel() } }) },
                counting: {
                    Benchmark.consume(
                        Task.immediate {
                            withUnsafeCurrentTask { unsafe $0?.cancel() }
                            do throws(CancellationError) {
                                try await Task<Never, Never>.never()
                            } catch {
                                Benchmark.consume(error)
                            }
                        }
                    )
                }
            )
        }

        @Test
        func `Swift.Task.cancellableValue`() {
            Self.record(
                "Swift.Task.cancellableValue",
                expected: 0,
                past: { Benchmark.consume(Task.immediate { await Self.finished.value }) },
                counting: { Benchmark.consume(Task.immediate { await Self.finished.cancellableValue }) }
            )
        }

        @Test
        func `Swift.Collection.trimming(_:) and trimming(where:)`() {
            Self.record("Swift.Collection.trimming(_:)", expected: 0) { Benchmark.consume(Self.trimmed(Self.array)) }
            Self.record("Swift.Collection.trimming(where:)", expected: 0) { Benchmark.consume(Self.trimmed(where: Self.array)) }
        }

        @Test
        func `Mutating calls, in place`() {
            var numbers = [1, 2, 3]
            var members: Set<Int> = [1, 2]
            Self.record("Swift.MutableCollection.move(offsets:to:)", expected: 0) {
                Benchmark.consume(numbers.move(offsets: CollectionOfOne(0), to: 3))
            }
            Self.record("Swift.SetAlgebra.toggle(_:)", expected: 0) {
                members.toggle(1)
                members.toggle(1)
                Benchmark.consume(members.count)
            }
            Self.record("Swift.SetAlgebra.replace(_:with:)", expected: 0) {
                members.replace(1, with: 1)
                Benchmark.consume(members.count)
            }
        }

        @Test
        func `Calls that return a new collection`() {
            Self.record("Swift.SetAlgebra.replacing(_:_:with:)", expected: 1) { Benchmark.consume(Set<Int>.replacing(Self.set, 1, with: 3)) }
            Self.record("Swift.Array.inserting(_:at:)", expected: 1) { Benchmark.consume(Self.array.inserting(4, at: 1)) }
            Self.record("Swift.Array.removing(at:)", expected: 1) { Benchmark.consume(Self.array.removing(at: 1)) }
            Self.record("Swift.MutableCollection.moving(offsets:to:)", expected: 1) {
                Benchmark.consume(Self.array.moving(offsets: CollectionOfOne(0), to: 2))
            }
            Self.record("Swift.Sequence.moving(offsets:to:)", expected: 1) {
                Benchmark.consume(Self.array.moving(offsets: [0, 1], to: 3))
            }
            Self.record("Swift.Result.all(_:)", expected: 1) {
                Benchmark.consume(
                    Result<Int, Never>.all {
                        1
                        2
                    }
                )
            }
            Self.record("Swift.Dictionary.Builder.buildExpression(_: S)", expected: 1) {
                Benchmark.consume([Int: Int].Builder.buildExpression(zip(Self.array, Self.array)))
            }
        }

        @Test
        func `Calls that read in place`() {
            var numbers = [1, 2, 3]
            var members: Set<Int> = [1, 2]
            Self.record("Swift.Collection.elements(in:)", expected: 0) { Benchmark.consume(Self.array.elements(in: 0..<2)) }
            Self.record("Swift.Array.elements(in: ClosedRange<Index>)", expected: 0) { Benchmark.consume(Self.array.elements(in: 0...1)) }
            Self.record("Swift.Sequence.first(_:id:)", expected: 0) { Benchmark.consume([Item].first(Self.items, id: 2)) }
            Self.record("Swift.Sequence.first(id:)", expected: 0) { Benchmark.consume(Self.items.first(id: 2)) }
            Self.record("Swift.StringProtocol.range(of:)", expected: 0) { Benchmark.consume("hello world".range(of: "world")) }
            Self.record("Swift.StringProtocol.removing(_:prefix:)", expected: 0) {
                Benchmark.consume(String.removing("hello world", prefix: "hello "))
            }
            Self.record("Swift.StringProtocol.removing(prefix:)", expected: 0) {
                Benchmark.consume("hello world".removing(prefix: "hello "))
            }
        }

        @Test
        func `Swift.StringProtocol.uppercased(_:) and lowercased(_:)`() {
            Self.record("Swift.StringProtocol.uppercased(_:)", expected: 1) {
                Benchmark.consume("a sentence that does not fit in a small string".uppercased(.first))
            }
            Self.record("Swift.StringProtocol.lowercased(_:)", expected: 1) {
                Benchmark.consume("A sentence that does not fit in a small string".lowercased(.first))
            }
        }

        @Test
        func `Swift.CollectionOfOne.Builder`() {
            typealias Builder = CollectionOfOne<Int>.Builder
            Self.record("Swift.CollectionOfOne.Builder.buildExpression(_:)", expected: 0) { Benchmark.consume(Builder.buildExpression(1)) }
            Self.record("Swift.CollectionOfOne.Builder.buildBlock(_:)", expected: 0) { Benchmark.consume(Builder.buildBlock(1)) }
            Self.record("Swift.CollectionOfOne.Builder.buildEither(first:)", expected: 0) { Benchmark.consume(Builder.buildEither(first: 1)) }
            Self.record("Swift.CollectionOfOne.Builder.buildEither(second:)", expected: 0) { Benchmark.consume(Builder.buildEither(second: 1)) }
            Self.record("Swift.CollectionOfOne.Builder.buildLimitedAvailability(_:)", expected: 0) {
                Benchmark.consume(Builder.buildLimitedAvailability(1))
            }
            Self.record("Swift.CollectionOfOne.Builder.buildFinalResult(_:)", expected: 0) { Benchmark.consume(Builder.buildFinalResult(1)) }
            Self.record("Swift.CollectionOfOne.init(_:)", expected: 0) {
                Benchmark.consume(CollectionOfOne<Int> { 1 })
            }
        }

        @Test
        func `Swift.Array.Sections.subscript(_:)`() {
            Self.record("Swift.Array.Sections.subscript(_:)", expected: 0) { Benchmark.consume(Self.sections[0]) }
        }

        // CEILING: The names of the sections are a public array, which one name takes storage for: part of the collection
        //   the caller asks for.
        @Test
        func `Swift.Array.Sections.init(elements:sectionName:)`() {
            Self.record("Swift.Array.Sections.init(elements:sectionName:)", expected: 1) {
                Benchmark.consume([Int].Sections<String>(elements: Self.array, sectionName: "All"))
            }
        }

        // CEILING: A stream that reads another sequence keeps that sequence's iterator in one object of its own: part of the
        //   stream the caller asks for, as the class instance an initializer returns is.
        @Test
        func `Swift.AsyncThrowingStream.init(_:), past a stream that forwards nothing`() {
            Self.record(
                "Swift.AsyncThrowingStream.init(_:)",
                expected: 1,
                past: { Benchmark.consume(AsyncThrowingStream<Int, any Swift.Error> { _ in }) },
                counting: { Benchmark.consume(AsyncThrowingStream(Self.stream)) }
            )
        }

        @Test
        func `Swift.InlineArray.init(_:), full and short`() {
            Self.record("Swift.InlineArray.init(_:)", expected: 0) {
                Benchmark.consume([3 of Int](Self.array))
            }
            #expect(Self.calls("Swift.InlineArray.init(_:), short", { Benchmark.consume([4 of Int](Self.array)) }) == 0)
        }
    }

    actor Counter {
        static let inline = Inline()
        nonisolated var unownedExecutor: UnownedSerialExecutor { Self.inline.asUnownedSerialExecutor() }

        func one() -> Int { 1 }

        func ran() -> Int { run { _ in 1 } }
    }

    final class Inline: SerialExecutor {
        func enqueue(_ job: consuming ExecutorJob) {
            job.runSynchronously(on: asUnownedSerialExecutor())
        }

        func checkIsolated() {}

        func isIsolatingCurrentContext() -> Bool? { true }
    }
#endif
