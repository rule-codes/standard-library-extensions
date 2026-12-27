extension Swift.Array where Element == Swift.UInt8 {
    @inlinable
    public func integer<T: Swift.FixedWidthInteger & Swift.UnsignedInteger>(littleEndian _: T.Type, at offset: Index) -> T? {
        let size = MemoryLayout<T>.size
        guard offset >= 0, offset <= count - size else { return nil }
        return self[offset..<(offset + size)].reversed().reduce(0) { value, byte in value << 8 | T(truncatingIfNeeded: byte) }
    }

    @inlinable
    public func string(zeroTerminatedAt offset: Index) -> Swift.String? {
        guard offset >= 0, offset < count else { return nil }
        return Swift.String(decoding: self[offset...].prefix { $0 != 0 }, as: Swift.UTF8.self)
    }
}
