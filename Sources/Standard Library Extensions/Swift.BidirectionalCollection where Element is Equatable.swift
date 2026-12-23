extension Swift.BidirectionalCollection where Element: Equatable {

    @inlinable
    public func ends(with suffix: some Swift.BidirectionalCollection<Element>) -> Bool {
        ends(with: suffix, by: ==)
    }
}
