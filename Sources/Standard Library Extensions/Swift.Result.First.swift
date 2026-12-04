extension Swift.Result where Success: Copyable {

    @resultBuilder
    public enum First {

        @inlinable
        public static func buildExpression(_ expression: Success) -> Result<Success, Failure> {
            .success(expression)
        }

        @inlinable
        public static func buildExpression(
            _ expression: Result<Success, Failure>
        ) -> Result<Success, Failure> {
            expression
        }

        @inlinable
        public static func buildPartialBlock(
            first: Result<Success, Failure>
        ) -> Result<Success, Failure> {
            first
        }

        @inlinable
        public static func buildPartialBlock(
            first: Result<Success, Failure>?
        ) -> Result<Success, Failure>? {
            first
        }

        @inlinable
        public static func buildPartialBlock(first: Void) -> Result<Success, Failure>? {
            nil
        }

        @inlinable
        public static func buildPartialBlock(first: Never) -> Result<Success, Failure> {}

        @inlinable
        public static func buildPartialBlock(
            accumulated: Result<Success, Failure>,
            next: Result<Success, Failure>
        ) -> Result<Success, Failure> {
            switch accumulated {
            case .success:
                accumulated

            case .failure:
                next
            }
        }

        @inlinable
        public static func buildPartialBlock(
            accumulated: Result<Success, Failure>,
            next: Result<Success, Failure>?
        ) -> Result<Success, Failure> {
            switch accumulated {
            case .success:
                accumulated

            case .failure:
                next ?? accumulated
            }
        }

        @inlinable
        public static func buildOptional(
            _ component: Result<Success, Failure>?
        ) -> Result<Success, Failure>? {
            component
        }

        @inlinable
        public static func buildEither(
            first: Result<Success, Failure>
        ) -> Result<Success, Failure> {
            first
        }

        @inlinable
        public static func buildEither(
            second: Result<Success, Failure>
        ) -> Result<Success, Failure> {
            second
        }

        @inlinable
        public static func buildArray(
            _ components: [Result<Success, Failure>]
        ) -> Result<Success, Failure>? {
            var lastFailure: Result<Success, Failure>?
            for component in components {
                switch component {
                case .success:
                    return component

                case .failure:
                    lastFailure = component
                }
            }
            return lastFailure
        }

        @inlinable
        public static func buildLimitedAvailability(
            _ component: Result<Success, Failure>
        ) -> Result<Success, Failure> {
            component
        }
    }
}
