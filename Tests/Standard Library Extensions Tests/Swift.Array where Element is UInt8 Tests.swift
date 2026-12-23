import Standard_Library_Extensions
import Testing

@Suite
struct `Swift.Array where Element is UInt8 Tests` {
    @Test
    func `little endian integers are read at an offset`() {
        let bytes: [UInt8] = [0xAA, 0x01, 0x02, 0x03, 0x04]
        #expect(bytes.integer(littleEndian: UInt32.self, at: 1) == 0x0403_0201)
        #expect(bytes.integer(littleEndian: UInt16.self, at: 3) == 0x0403)
        #expect(bytes.integer(littleEndian: UInt8.self, at: 0) == 0xAA)
    }

    @Test
    func `little endian is nil where the bytes do not hold the integer`() {
        let bytes: [UInt8] = [1, 2, 3]
        #expect(bytes.integer(littleEndian: UInt32.self, at: 0) == nil)
        #expect(bytes.integer(littleEndian: UInt16.self, at: 2) == nil)
        #expect(bytes.integer(littleEndian: UInt8.self, at: -1) == nil)
        #expect(bytes.integer(littleEndian: UInt8.self, at: .max) == nil)
    }

    @Test
    func `zero terminated strings stop at a zero byte or the end`() {
        let bytes: [UInt8] = [0x61, 0x62, 0, 0x63]
        #expect(bytes.string(zeroTerminatedAt: 0) == "ab")
        #expect(bytes.string(zeroTerminatedAt: 2)?.isEmpty == true)
        #expect(bytes.string(zeroTerminatedAt: 3) == "c")
        #expect(bytes.string(zeroTerminatedAt: 4) == nil)
        #expect(bytes.string(zeroTerminatedAt: -1) == nil)
    }
}
