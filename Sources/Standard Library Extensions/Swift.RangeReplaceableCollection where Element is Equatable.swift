#if hasFeature(Embedded)

    extension Swift.RangeReplaceableCollection where Element: Equatable {

        @inlinable
        public func replacing(
            _ pattern: some Swift.Collection<Element>,
            with replacement: some Swift.Collection<Element>,
            maxReplacements: Int = .max
        ) -> Self {
            var remaining = maxReplacements
            var result = Self()
            guard !pattern.isEmpty else {
                for element in self {
                    if remaining > 0 {
                        result.append(contentsOf: replacement)
                        remaining -= 1
                    }
                    result.append(element)
                }
                if remaining > 0 { result.append(contentsOf: replacement) }
                return result
            }
            var rest = self[...]
            while remaining > 0, let match = rest.range(of: pattern) {
                remaining -= 1
                result.append(contentsOf: rest[..<match.lowerBound])
                result.append(contentsOf: replacement)
                rest = rest[match.upperBound...]
            }
            result.append(contentsOf: rest)
            return result
        }
    }

#endif
