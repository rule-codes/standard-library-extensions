extension Swift.Set where Element == Swift.String {

    @frozen public enum Refusal: Swift.Error, Swift.Hashable {

        case count(Int)

        case characters(Element)

        case absent(Element)
    }
}

extension Swift.Set<Swift.String>.Refusal {

    @inlinable
    public func fold<Result>(
        count: (Int) -> Result,
        characters: (Element) -> Result,
        absent: (Element) -> Result
    ) -> Result {
        switch self {
        case .count(let length): count(length)
        case .characters(let text): characters(text)
        case .absent(let text): absent(text)
        }
    }
}
