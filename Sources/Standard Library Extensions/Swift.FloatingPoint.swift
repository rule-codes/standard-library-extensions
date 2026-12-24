extension Swift.FloatingPoint {

    @inlinable
    @_disfavoredOverload
    public func interpolated(to other: Self, at share: Self) -> Self {
        self + share * (other - self)
    }
}
