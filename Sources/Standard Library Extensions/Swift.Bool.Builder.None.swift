extension Swift.Bool.Builder {

    @resultBuilder
    public enum None {

        @inlinable
        public static func buildExpression(_ expression: Bool) -> Bool {
            !expression
        }

        @inlinable
        public static func buildPartialBlock(first: Bool) -> Bool {
            first
        }

        @inlinable
        public static func buildPartialBlock(first: Void) -> Bool {
            true
        }

        @inlinable
        public static func buildPartialBlock(first: Never) -> Bool {}

        @inlinable
        public static func buildPartialBlock(accumulated: Bool, next: Bool) -> Bool {
            accumulated && next
        }

        @inlinable
        public static func buildBlock() -> Bool {
            true
        }

        @inlinable
        public static func buildOptional(_ component: Bool?) -> Bool {
            component ?? true
        }

        @inlinable
        public static func buildEither(first: Bool) -> Bool {
            first
        }

        @inlinable
        public static func buildEither(second: Bool) -> Bool {
            second
        }

        @inlinable
        public static func buildArray(_ components: [Bool]) -> Bool {
            components.allSatisfy { $0 }
        }

        @inlinable
        public static func buildLimitedAvailability(_ component: Bool) -> Bool {
            component
        }
    }
}
