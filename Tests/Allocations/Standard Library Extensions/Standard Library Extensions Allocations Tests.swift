#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Standard_Library_Extensions
    import Testing

    /// The counted calls of the public declarations `rule codes allocations --count` cannot call itself: those it
    /// has no value for, those that mutate or are async, and those whose call is the same as another's.
    extension Allocations {
        /// Counts `body` past `baseline`, prints the count of `call` for census, and expects it to hold: what the
        /// declaration makes beyond the scaffolding both share, such as the task an async call runs in.
        static func record(_ call: String, expected: UInt, past baseline: () -> Void, counting body: () -> Void) {
            let base = calls(baseline)
            let measured = calls(body)
            let count = measured > base ? measured - base : 0
            print("counted\t\(call)\t\(count)\t\(expected)\tStandard_Library_Extensions")
            #expect(expected == 0 ? count == 0 : count <= expected, "\(call)")
        }

        struct Item: Identifiable {
            let id: Int
        }

        /// A value of `Swift.Mirror.Writer`, which has no public initializer: the writer `bytes(of:)` hands a
        /// `Swift.Mirror.Written` value, kept.
        struct Kept: Swift.Mirror.Written {
            let label = "kept"

            func write(into writer: Swift.Mirror.Writer) -> Bool {
                Allocations.handed = writer
                return true
            }
        }

        // SAFETY: set once, by the first read of `kept`, on the thread that reads it.
        nonisolated(unsafe) static var handed: Swift.Mirror.Writer?
        // SAFETY: set once, when first read, and used only by the serialized tests of this suite.
        nonisolated(unsafe) static let kept: Swift.Mirror.Writer = {
            _ = Swift.Mirror.bytes(of: Kept())
            return handed!
        }()

        // SAFETY: changed only by the serialized tests of this suite, one at a time.
        nonisolated(unsafe) static var numbers = [1, 2, 3]
        // SAFETY: changed only by the serialized tests of this suite, one at a time.
        nonisolated(unsafe) static var members: Set<Int> = [1, 2]
        static let array = [1, 2, 3]
        static let set: Set<Int> = [1, 2]
        static let items = [Item(id: 1), Item(id: 2)]
        static let finished: Task<Int, Never> = Task.immediate { 1 }
        static let counter = Counter()
        static let pairs = [(1, 1), (2, 2)]
        static let stream = AsyncStream<Int> { $0.finish() }
        static let pair: (Int, Int)? = (1, 1)

        static let one: Set<Int> = [1]

        static func trimmed<C: Swift.Collection>(_ collection: C) -> C.SubSequence where C.Element == Int {
            collection.trimming(Self.one)
        }

        static func trimmed<C: Swift.Collection>(where collection: C) -> C.SubSequence where C.Element == Int {
            collection.trimming { $0 == 1 }
        }

        @Test
        func `Swift.Actor.run(_:), its synchronous and its async form`() {
            Self.record(
                "Swift.Actor.run(_:)",
                expected: 0,
                past: {
                    Benchmark.consume(Self.counter.assumeIsolated { _ in 1 })
                    Benchmark.consume(Task.immediate { 1 })
                },
                counting: {
                    Benchmark.consume(Self.counter.assumeIsolated { $0.run { _ in 1 } })
                    Benchmark.consume(Task.immediate { await Self.counter.run { _ async in 1 } })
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
            Self.record("Swift.MutableCollection.move(offsets:to:)", expected: 0) {
                Self.numbers.move(offsets: CollectionOfOne(0), to: 3)
                Benchmark.consume(Self.numbers.count)
            }
            Self.record("Swift.SetAlgebra.toggle(_:)", expected: 0) {
                Self.members.toggle(1)
                Self.members.toggle(1)
                Benchmark.consume(Self.members.count)
            }
            Self.record("Swift.SetAlgebra.replace(_:with:)", expected: 0) {
                Self.members.replace(1, with: 1)
                Benchmark.consume(Self.members.count)
            }
        }

        @Test
        func `Calls that return a new collection`() {
            Self.record("Swift.SetAlgebra.toggling(_:_:)", expected: 1) { Benchmark.consume(Set<Int>.toggling(Self.set, 3)) }
            Self.record("Swift.SetAlgebra.replacing(_:_:with:)", expected: 1) { Benchmark.consume(Set<Int>.replacing(Self.set, 1, with: 3)) }
            Self.record("Swift.Array.inserting(_:at:)", expected: 1) { Benchmark.consume(Self.array.inserting(4, at: 1)) }
            Self.record("Swift.Array.removing(at:)", expected: 1) { Benchmark.consume(Self.array.removing(at: 1)) }
            Self.record("Swift.MutableCollection.moving(offsets:to:)", expected: 1) {
                Benchmark.consume(Self.array.moving(offsets: CollectionOfOne(0), to: 2))
            }
            Self.record("Swift.Sequence.moving(offsets:to:)", expected: 1) {
                Benchmark.consume(Self.array.moving(offsets: [0, 1], to: 3))
            }
            Self.record("Swift.Set.Cartesian.product(_:)", expected: 1) { Benchmark.consume(Self.set.cartesian.product(Self.set)) }
            Self.record("Swift.Set.Cartesian.square()", expected: 1) { Benchmark.consume(Self.set.cartesian.square()) }
            Self.record("Swift.Set<String>.Reserved.escape(_:)", expected: 1) { Benchmark.consume(Set<String>.swift.escape("class")) }
            Self.record("Swift.Result.all(_:)", expected: 1) {
                Benchmark.consume(
                    Result<Int, Never>.all {
                        1
                        2
                    }
                )
            }
            Self.record("Swift.Dictionary.Builder.buildExpression(_:)", expected: 3) {
                Benchmark.consume([Int: Int].Builder.buildExpression((1, 1)))
                Benchmark.consume([Int: Int].Builder.buildExpression(Self.pair))
                Benchmark.consume([Int: Int].Builder.buildExpression(Self.pairs))
            }
        }

        @Test
        func `Calls that read in place`() {
            Self.record("Swift.Array.elements(in:)", expected: 0) {
                Benchmark.consume(Self.array.elements(in: 0..<2))
                Benchmark.consume(Self.array.elements(in: 0...1))
            }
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
        func `Swift.Mirror.Writer, the writer bytes(of:) hands a written value`() {
            Self.record("Swift.Mirror.Writer.number(_:)", expected: 0) { Self.kept.number(UInt64(7)) }
            Self.record("Swift.Mirror.Writer.float(_:)", expected: 0) { Self.kept.float(1.5) }
            Self.record("Swift.Mirror.Writer.again(_:)", expected: 0) { Benchmark.consume(Self.kept.again(Self.array)) }
            Self.record("Swift.Mirror.Writer.write(_:)", expected: 0) { Benchmark.consume(Self.kept.write(7)) }
            Self.record("Swift.Mirror.Writer.shared(_:_:)", expected: 0) {
                Benchmark.consume(Self.kept.shared(Self.array) { writer in writer.write(1) })
            }
        }

        /// A stream that reads another sequence keeps that sequence's iterator in one object of its own: part of the
        /// stream the caller asks for, as the class instance an initializer returns is.
        @Test
        func `Swift.AsyncThrowingStream.init(_:), past a stream that forwards nothing`() {
            Self.record(
                "Swift.AsyncThrowingStream.init(_:)",
                expected: 1,
                past: { Benchmark.consume(AsyncThrowingStream<Int, any Swift.Error> { _ in }) },
                counting: { Benchmark.consume(AsyncThrowingStream(Self.stream)) }
            )
        }
    }

    actor Counter {
        static let inline = Inline()
        nonisolated var unownedExecutor: UnownedSerialExecutor { Self.inline.asUnownedSerialExecutor() }
    }

    /// An executor that runs each job at once on the thread that enqueues it, and holds every context isolated, so
    /// an actor's calls can be counted on the counting thread.
    final class Inline: SerialExecutor {
        func enqueue(_ job: consuming ExecutorJob) {
            job.runSynchronously(on: asUnownedSerialExecutor())
        }

        func checkIsolated() {}

        func isIsolatingCurrentContext() -> Bool? { true }
    }
#endif
