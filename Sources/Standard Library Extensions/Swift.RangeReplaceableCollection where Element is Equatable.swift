#if hasFeature(Embedded)

    extension Swift.RangeReplaceableCollection where Element: Equatable {

        @inlinable
        public func replacing(
            _ pattern: some Swift.Collection<Element>,
            with replacement: some Swift.Collection<Element>
        ) -> Self {
            var result = Self()
            guard !pattern.isEmpty else {
                result.append(contentsOf: replacement)
                for element in self {
                    result.append(element)
                    result.append(contentsOf: replacement)
                }
                return result
            }
            var rest = self[...]
            while let match = rest.range(of: pattern) {
                result.append(contentsOf: rest[..<match.lowerBound])
                result.append(contentsOf: replacement)
                rest = rest[match.upperBound...]
            }
            result.append(contentsOf: rest)
            return result
        }
    }

#endif
