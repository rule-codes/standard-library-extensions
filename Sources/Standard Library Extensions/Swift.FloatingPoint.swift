extension Swift.FloatingPoint {

    @inlinable
    public func interpolated(to other: Self, at share: Self) -> Self {
        self + share * (other - self)
    }
}
