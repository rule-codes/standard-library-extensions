import Standard_Library_Extensions
import Standard_Library_Extensions_Span
import Testing

enum `Span Tests` {}

extension `Span Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Span Tests`.Test.Unit {
    @Test
    func `the nested names are the standard library spans`() {
        #expect(Span<UInt8>.Mutable.self == MutableSpan<UInt8>.self)
        #expect(Span<UInt8>.Output.self == OutputSpan<UInt8>.self)
        #expect(Span<UInt8>.Raw.self == RawSpan.self)
        #expect(Span<UInt8>.Raw.Mutable.self == MutableRawSpan.self)
        #expect(Span<UInt8>.Raw.Output.self == OutputRawSpan.self)
    }

    @Test
    func `a raw span is named without an element in a type position`() {
        let bytes: [UInt8] = [1, 2, 3]
        let raw: Span.Raw = bytes.span.bytes
        #expect(raw.byteCount == 3)
    }

    @Test
    func `an element is given inside the span and nothing outside it`() {
        let bytes: [UInt8] = [1, 2, 3]
        let span = bytes.span
        #expect([-1, 0, 2, 3, .min, .max].map { span.element(at: $0) } == [nil, 1, 3, nil, nil, nil])
    }
}
