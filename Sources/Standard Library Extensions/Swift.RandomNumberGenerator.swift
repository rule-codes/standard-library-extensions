extension Swift.RandomNumberGenerator {

    @inlinable
    @_disfavoredOverload
    public mutating func unit<Value: BinaryFloatingPoint>(as _: Value.Type = Value.self) -> Value {
        let bits = Swift.min(Value.significandBitCount + 1, UInt64.bitWidth)
        let step = Value(sign: .plus, exponent: Value.Exponent(-bits), significand: 1)
        return Value(next() >> UInt64(UInt64.bitWidth - bits)) * step
    }
}
