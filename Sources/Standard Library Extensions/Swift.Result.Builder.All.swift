extension Swift.Result.Builder {

    @resultBuilder
    public enum All {

        @inlinable
        public static func buildExpression(_ expression: Success) -> Result<[Success], Failure> {
            .success([expression])
        }

        @inlinable
        public static func buildExpression(
            _ expression: Result<Success, Failure>
        ) -> Result<[Success], Failure> {
            expression.map { [$0] }
        }

        @inlinable
        public static func buildPartialBlock(
            first: Result<[Success], Failure>
        ) -> Result<[Success], Failure> {
            first
        }

        @inlinable
        public static func buildPartialBlock(first: Void) -> Result<[Success], Failure> {
            .success([])
        }

        @inlinable
        public static func buildPartialBlock(
            accumulated: Result<[Success], Failure>,
            next: Result<[Success], Failure>
        ) -> Result<[Success], Failure> {
            switch (accumulated, next) {
            case (.success(let accValues), .success(let nextValues)):
                .success(accValues + nextValues)

            case (.failure(let error), _):
                .failure(error)

            case (_, .failure(let error)):
                .failure(error)
            }
        }

        @inlinable
        public static func buildBlock() -> Result<[Success], Failure> {
            .success([])
        }

        @inlinable
        public static func buildOptional(
            _ component: Result<[Success], Failure>?
        ) -> Result<[Success], Failure> {
            component ?? .success([])
        }

        @inlinable
        public static func buildEither(
            first: Result<[Success], Failure>
        ) -> Result<[Success], Failure> {
            first
        }

        @inlinable
        public static func buildEither(
            second: Result<[Success], Failure>
        ) -> Result<[Success], Failure> {
            second
        }

        @inlinable
        public static func buildArray(
            _ components: [Result<[Success], Failure>]
        ) -> Result<[Success], Failure> {
            var count = 0
            for component in components {
                guard case .success(let values) = component else { break }
                let (sum, isTooLarge) = count.addingReportingOverflow(values.count)
                guard !isTooLarge else { break }
                count = sum
            }
            var collected: [Success] = []
            collected.reserveCapacity(count)
            for component in components {
                switch component {
                case .success(let values):
                    collected.append(contentsOf: values)

                case .failure(let error):
                    return .failure(error)
                }
            }
            return .success(collected)
        }

        @inlinable
        public static func buildLimitedAvailability(
            _ component: Result<[Success], Failure>
        ) -> Result<[Success], Failure> {
            component
        }
    }
}
