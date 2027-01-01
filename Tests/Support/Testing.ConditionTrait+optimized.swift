public import Testing

extension Testing::Trait where Self == Testing::ConditionTrait {

    public static var optimized: Self {
        .enabled(if: !_isDebugAssertConfiguration(), "holds only in an optimized build")
    }
}
