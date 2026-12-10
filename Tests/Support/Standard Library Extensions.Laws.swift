public import Standard_Library_Extensions

extension `Standard Library Extensions` {

    @frozen public enum Laws {}
}

extension `Standard Library Extensions`.Laws {

    public static func builders(evaluateEvery components: [Bool]) -> Bool {
        let first = components.first ?? true
        let second = components.last ?? true
        var evaluated = 0
        func count(_ value: Bool) -> Bool {
            evaluated += 1
            return value
        }
        _ = Bool.all {
            count(first)
            count(second)
        }
        _ = Bool.any {
            count(first)
            count(second)
        }
        _ = Bool.one {
            count(first)
            count(second)
        }
        _ = Bool.none {
            count(first)
            count(second)
        }
        _ = Bool?.first {
            count(first)
            count(second)
        }
        return evaluated == 10
    }

    public static func dictionary<Key: Hashable, Value: Equatable>(
        key: Key,
        earlier: Value,
        later: Value
    ) -> Bool {
        let within: [Key: Value] = .init { [(key, earlier), (key, later)] }
        let across: [Key: Value] = .init {
            (key, earlier)
            (key, later)
        }
        return within[key] == later && across[key] == later && within.count == 1 && across.count == 1
    }

    public static func set<Element: Hashable>(_ first: Set<Element>, _ second: Set<Element>) -> Bool {
        Set<Element> {
            first
            second
        } == first.union(second)
    }

    public static func string(joining first: String, _ second: String) -> Bool {
        let joined = String {
            first
            second
        }
        let substring = Substring {
            first
            second
        }
        let expected = first.isEmpty ? second : first + "\n" + second
        return joined == expected && substring == expected
    }

    public static func optional<Value: Equatable>(first components: [Value?]) -> Bool {
        let built = Value?.first {
            for component in components { component }
        }
        return built == components.first { $0 != nil }.flatMap { $0 }
    }

    public static func result<Success: Equatable, Failure: Swift.Error & Equatable>(
        first components: [Result<Success, Failure>]
    ) -> Bool {
        let built: Result<Success, Failure>? = Result<Success, Failure>.first {
            for component in components { component }
        }
        let expected = components.first { $0.success != nil } ?? components.last
        return built == expected
    }

    public static func result<Success: Equatable, Failure: Swift.Error & Equatable>(
        all components: [Result<Success, Failure>]
    ) -> Bool {
        let built = Result<Success, Failure>.all {
            for component in components { component }
        }
        if let failure = components.first(where: { $0.failure != nil })?.failure {
            return built.failure == failure
        }
        return built.success == components.compactMap(\.success)
    }

    public static func quantifiers(_ values: [Bool]) -> Bool {
        let all = Bool.all { for value in values { value } }
        let any = Bool.any { for value in values { value } }
        let none = Bool.none { for value in values { value } }
        let one = Bool.one { for value in values { value } }
        let trues = values.count { $0 }
        return all == (trues == values.count) && any == (trues > 0) && none == (trues == 0) && one == (trues == 1)
    }

    public static func bound<Bound: Comparable>(_ bound: Bound) -> Bool {
        let ranges: [ClosedRange<Bound>] = ClosedRange<Bound>.Builder.buildExpression(bound)
        return ranges == [bound...bound]
    }

    public static func element<C: Swift.Collection>(
        _ collection: C,
        at index: C.Index
    ) -> Bool where C.Element: Equatable {
        guard collection.indices.contains(index) else { return collection.element(at: index) == nil }
        return collection.element(at: index) == collection[index]
    }

    public static func elements<Element: Equatable>(
        _ array: [Element],
        in range: Range<[Element].Index>
    ) -> Bool {
        let inside = range.lowerBound >= 0 && range.upperBound <= array.count
        let slice = array[...]
        guard inside else { return array.elements(in: range) == nil && slice.elements(in: range) == nil }
        return array.elements(in: range).map(Array.init) == Array(array[range])
            && slice.elements(in: range).map(Array.init) == Array(array[range])
    }

    public static func move<Element: Equatable>(
        _ array: [Element],
        offsets: [[Element].Index],
        to destination: [Element].Index
    ) -> Bool {
        let moved = Set(offsets).sorted()
        var result = array
        result.move(offsets: offsets, to: destination)
        let kept = array.indices.filter { !moved.contains($0) }
        let before = kept.filter { $0 < destination }.map { array[$0] }
        let after = kept.filter { $0 >= destination }.map { array[$0] }
        return result == before + moved.map { array[$0] } + after
    }

    public static func range(of needle: String, in haystack: String) -> Bool {
        let bytes = Array(haystack.utf8)
        let target = Array(needle.utf8)
        let first = (0...max(0, bytes.count - target.count)).first { start in
            start + target.count <= bytes.count && Array(bytes[start..<(start + target.count)]) == target
        }
        guard let range = haystack.range(of: needle) else { return first == nil }
        let start = haystack.utf8.distance(from: haystack.startIndex, to: range.lowerBound)
        let count = haystack.utf8.distance(from: range.lowerBound, to: range.upperBound)
        return start == first && count == target.count
    }

    public static func range<Bound: Strideable>(
        _ range: Range<Bound>,
        _ other: Range<Bound>
    ) -> Bool where Bound.Stride: SignedInteger {
        let lower = Swift.max(range.lowerBound, other.lowerBound)
        let upper = Swift.min(range.upperBound, other.upperBound)
        let intersection: Range<Bound>? = lower < upper ? lower..<upper : nil
        let split: Bool
        if let parts = range.split(at: other.lowerBound) {
            split =
                range.lowerBound < other.lowerBound && other.lowerBound < range.upperBound
                && parts.lower == range.lowerBound..<other.lowerBound && parts.upper == other.lowerBound..<range.upperBound
        } else {
            split = !(range.lowerBound < other.lowerBound && other.lowerBound < range.upperBound)
        }
        return range.overlap(other) == intersection && range.clamped(to: other) == intersection && split
    }

    public static func range<Bound: Strideable>(
        _ range: ClosedRange<Bound>,
        _ other: ClosedRange<Bound>
    ) -> Bool {
        let lower = Swift.max(range.lowerBound, other.lowerBound)
        let upper = Swift.min(range.upperBound, other.upperBound)
        let intersection: ClosedRange<Bound>? = lower <= upper ? lower...upper : nil
        return range.overlap(other) == intersection && range.clamped(to: other) == intersection
    }

    public static func mean<Element: BinaryInteger>(_ values: [Element]) -> Bool {
        guard !values.isEmpty else { return values.mean() == nil }
        return values.mean() == values.reduce(0, +) / Element(values.count)
    }

    public static func mean<Element: BinaryFloatingPoint>(_ values: [Element]) -> Bool {
        guard !values.isEmpty else { return values.mean() == nil }
        return values.mean() == values.reduce(0, +) / Element(values.count)
    }

    public static func uniqued<Element: Hashable>(_ array: [Element]) -> Bool {
        var seen: Set<Element> = []
        return array.uniqued() == array.filter { seen.insert($0).inserted }
    }

    public static func inverted<Key: Hashable, Value: Hashable>(_ dictionary: [Key: Value]) -> Bool {
        let inverted = dictionary.inverted()
        return inverted.count == Set(dictionary.values).count
            && inverted.allSatisfy { dictionary[$0.value] == $0.key }
    }

    public static func member<Element: Hashable>(
        _ set: Set<Element>,
        member: Element,
        replacement: Element
    ) -> Bool {
        var toggled = set
        toggled.toggle(member)
        var replaced = set
        replaced.replace(member, with: replacement)
        let toggles = set.contains(member) ? toggled == set.subtracting([member]) : toggled == set.union([member])
        let replaces =
            set.contains(member) ? replaced == set.subtracting([member]).union([replacement]) : replaced == set
        return toggles && replaces
    }

    public static func leading(_ string: String) -> Bool {
        let first = string.prefix(1)
        let rest = string.dropFirst()
        let lowercase = string.prefix { $0.isLowercase }
        let capitals = string.prefix { $0.isUppercase }.count
        let lowered = capitals > 1 && capitals < string.count ? capitals - 1 : capitals
        return string.uppercased(.first) == first.uppercased() + rest
            && string.lowercased(.first) == first.lowercased() + rest
            && string.uppercased(.word) == lowercase.uppercased() + string.dropFirst(lowercase.count)
            && string.lowercased(.word) == string.prefix(lowered).lowercased() + string.dropFirst(lowered)
    }

    public static func unit<Generator: RandomNumberGenerator>(_ generator: Generator) -> Bool {
        var drawn = generator
        var copy = generator
        let double = drawn.unit(as: Double.self)
        var floatDrawn = generator
        var floatCopy = generator
        let float = floatDrawn.unit(as: Float.self)
        return double == Double(copy.next() >> 11) * 0x1p-53 && double >= 0 && double < 1
            && float == Float(floatCopy.next() >> 40) * 0x1p-24 && float >= 0 && float < 1
    }

    public static func actor<A: Actor>(
        _ actor: A,
        read: @escaping @Sendable (isolated A) -> Int,
        write: @escaping @Sendable (isolated A, Int) -> Void
    ) async -> Bool {
        let steps = 100
        let start = await actor.run { read($0) }
        await withTaskGroup(of: Void.self) { group in
            for _ in 0..<steps {
                group.addTask {
                    await actor.run { isolated in
                        write(isolated, read(isolated) + 1)
                    }
                }
            }
        }
        return await actor.run { read($0) } == start + steps
    }

    public static func stream<Base: AsyncSequence & Sendable>(
        _ make: () -> Base
    ) async -> Bool where Base.Element: Sendable & Equatable {
        var expected: [Base.Element] = []
        var expectedError: (any Swift.Error)?
        do {
            for try await element in make() { expected.append(element) }
        } catch {
            expectedError = error
        }
        var received: [Base.Element] = []
        var receivedError: (any Swift.Error)?
        do {
            for try await element in AsyncThrowingStream(make()) { received.append(element) }
        } catch {
            receivedError = error
        }
        return received == expected && (expectedError == nil) == (receivedError == nil)
    }
}
