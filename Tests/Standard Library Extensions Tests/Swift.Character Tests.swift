import Testing

@testable import Standard_Library_Extensions

enum `Character Tests` {}

extension `Character Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Character Tests`.Test.Unit {
    @Test
    func `The C0 separators are the ASCII control code points`() {
        #expect(Character.Separator.unit.asciiValue == 0x1F)
        #expect(Character.Separator.record.asciiValue == 0x1E)
        #expect(Character.Separator.group.asciiValue == 0x1D)
        #expect(Character.Separator.file.asciiValue == 0x1C)
    }

    @Test
    func `Joining on the unit separator splits back`() {
        let joined = ["a b", "c"].joined(separator: String(Character.Separator.unit))
        #expect(joined.split(separator: Character.Separator.unit) == ["a b", "c"])
    }
}
