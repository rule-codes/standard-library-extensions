extension Swift.Set where Element == Swift.String {

    @inlinable
    @_disfavoredOverload
    public func member<Failure: Swift.Error>(
        _ text: some StringProtocol,
        where isAllowed: (Character) -> Bool,
        else refuse: (Refusal) -> Failure
    ) throws(Failure) -> Element {
        let text = Element(text)
        if let position = firstIndex(of: text) { return self[position] }
        let count = text.count
        guard contains(where: { $0.count == count }) else { throw refuse(.count(count)) }
        throw refuse(text.allSatisfy(isAllowed) ? .absent(text) : .characters(text))
    }

    @inlinable
    @_disfavoredOverload
    public func member<Text: StringProtocol, Failure: Swift.Error>(
        _ text: Text,
        cased convert: (Text) -> Element,
        where isAllowed: (Character) -> Bool,
        else refuse: (Refusal) -> Failure
    ) throws(Failure) -> Element {
        guard text.allSatisfy({ $0.isASCII }) else { throw refuse(.characters(Element(text))) }
        return try member(convert(text), where: isAllowed, else: refuse)
    }
}
