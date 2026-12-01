extension Swift.Span where Element: ~Copyable {

    public typealias Mutable = Swift.MutableSpan<Element>

    public typealias Output = Swift.OutputSpan<Element>
}
