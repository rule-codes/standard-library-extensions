extension Swift.Collection where Element: CustomStringConvertible {

    @inlinable
    @_disfavoredOverload
    public func joined(separator: String) -> String {
        guard let head = first else { return "" }
        var length = dropFirst().count &* separator.utf8.count
        for element in self { length &+= element.description.utf8.count }
        var result = ""
        result.reserveCapacity(length)
        result.append(head.description)
        for element in dropFirst() {
            result.append(separator)
            result.append(element.description)
        }
        return result
    }
}
