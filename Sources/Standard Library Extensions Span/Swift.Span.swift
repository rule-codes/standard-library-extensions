extension Swift.Span where Element: ~Copyable {

    public typealias Mutable = Swift.MutableSpan<Element>

    public typealias Output = Swift.OutputSpan<Element>
}

extension Swift.Span {

    @inlinable
    public func element(at index: Index) -> Element? {
        index >= 0 && index < count ? self[index] : nil
    }
}
