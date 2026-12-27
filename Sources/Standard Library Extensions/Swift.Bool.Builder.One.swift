extension Swift.Bool.Builder {

    @resultBuilder
    public enum One {

        @inlinable
        public static func buildExpression(_ expression: Bool) -> Count {
            expression ? .one : .none
        }

        @inlinable
        public static func buildPartialBlock(first: Count) -> Count {
            first
        }

        @inlinable
        public static func buildPartialBlock(first: Void) -> Count {
            .none
        }

        @inlinable
        public static func buildPartialBlock(accumulated: Count, next: Count) -> Count {
            accumulated.adding(next)
        }

        @inlinable
        public static func buildBlock() -> Count {
            .none
        }

        @inlinable
        public static func buildOptional(_ component: Count?) -> Count {
            component ?? .none
        }

        @inlinable
        public static func buildEither(first: Count) -> Count {
            first
        }

        @inlinable
        public static func buildEither(second: Count) -> Count {
            second
        }

        @inlinable
        public static func buildArray(_ components: [Count]) -> Count {
            components.reduce(.none) { $0.adding($1) }
        }

        @inlinable
        public static func buildLimitedAvailability(_ component: Count) -> Count {
            component
        }

        @inlinable
        public static func buildFinalResult(_ component: Count) -> Bool {
            component == .one
        }
    }
}
