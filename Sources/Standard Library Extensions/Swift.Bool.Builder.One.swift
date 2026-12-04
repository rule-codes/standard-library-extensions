extension Swift.Bool.Builder {

    @resultBuilder
    public enum One {

        @inlinable
        public static func buildExpression(_ expression: Bool) -> Int {
            expression ? 1 : 0
        }

        @inlinable
        public static func buildPartialBlock(first: Int) -> Int {
            first
        }

        @inlinable
        public static func buildPartialBlock(first: Void) -> Int {
            0
        }

        @inlinable
        public static func buildPartialBlock(first: Never) -> Int {}

        @inlinable
        public static func buildPartialBlock(accumulated: Int, next: Int) -> Int {
            accumulated + next
        }

        @inlinable
        public static func buildBlock() -> Int {
            0
        }

        @inlinable
        public static func buildOptional(_ component: Int?) -> Int {
            component ?? 0
        }

        @inlinable
        public static func buildEither(first: Int) -> Int {
            first
        }

        @inlinable
        public static func buildEither(second: Int) -> Int {
            second
        }

        @inlinable
        public static func buildArray(_ components: [Int]) -> Int {
            components.reduce(0, +)
        }

        @inlinable
        public static func buildLimitedAvailability(_ component: Int) -> Int {
            component
        }

        @inlinable
        public static func buildFinalResult(_ component: Int) -> Bool {
            component == 1
        }
    }
}
