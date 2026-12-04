extension Swift.FloatingPoint {

    @inlinable
    public func isApproximatelyEqual(to other: Self, tolerance: Self) -> Bool {
        abs(self - other) <= tolerance
    }

    @inlinable
    public func lerp(to other: Self, t: Self) -> Self {
        self + t * (other - self)
    }
}
