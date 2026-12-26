import Testing

@testable import Standard_Library_Extensions

enum `Set where Element is String Tests` {}

extension `Set where Element is String Tests` {
    @Suite struct Test {
        static let codes: Set<String> = ["ko", "nl"]
        static let mixed: Set<String> = ["a", "abc"]

        @Suite struct Unit {}
    }
}

extension `Set where Element is String Tests`.Test {
    static func plain(_ text: String) throws(Set<String>.Refusal) -> String {
        try codes.member(text, where: \.isLowercase, else: { $0 })
    }

    static func cased(_ text: String) throws(Set<String>.Refusal) -> String {
        try codes.member(text, cased: { $0.lowercased() }, where: \.isLowercase, else: { $0 })
    }
}

extension `Set where Element is String Tests`.Test.Unit {
    typealias Test = `Set where Element is String Tests`.Test

    @Test
    func `member(_:where:else:) gives the member that equals the text`() throws {
        #expect(try Test.plain("nl") == "nl")
        #expect(try Test.codes.member("xnl".dropFirst(), where: \.isLowercase, else: { $0 }) == "nl")
    }

    @Test
    func `a text no member has the length of is refused by its count first`() {
        #expect(throws: Set<String>.Refusal.count(3)) { try Test.plain("nl1") }
        #expect(throws: Set<String>.Refusal.count(0)) { try Test.plain("") }
        #expect(throws: Set<String>.Refusal.count(1)) { try Test.plain("é") }
    }

    @Test
    func `a character outside the alphabet is named before the absence`() {
        #expect(throws: Set<String>.Refusal.characters("n1")) { try Test.plain("n1") }
        #expect(throws: Set<String>.Refusal.characters("NL")) { try Test.plain("NL") }
    }

    @Test
    func `a text of the right length and alphabet that is no member is absent`() {
        #expect(throws: Set<String>.Refusal.absent("xx")) { try Test.plain("xx") }
    }

    @Test
    func `the members may differ in length, and an empty set refuses every text by its count`() {
        let empty: Set<String> = []
        #expect(throws: Set<String>.Refusal.absent("b")) { try Test.mixed.member("b", where: \.isLowercase, else: { $0 }) }
        #expect(throws: Set<String>.Refusal.count(2)) { try Test.mixed.member("ab", where: \.isLowercase, else: { $0 }) }
        #expect(throws: Set<String>.Refusal.count(2)) { try empty.member("ab", where: \.isLowercase, else: { $0 }) }
    }

    @Test
    func `member(_:cased:where:else:) looks for the text in the case of the set`() throws {
        #expect(try Test.cased("Nl") == "nl")
        #expect(throws: Set<String>.Refusal.count(3)) { try Test.cased("NLD") }
        #expect(throws: Set<String>.Refusal.characters("n1")) { try Test.cased("N1") }
        #expect(throws: Set<String>.Refusal.absent("xx")) { try Test.cased("XX") }
    }

    @Test
    func `a text outside ASCII is refused as given, before its case is changed to a member`() {
        #expect(throws: Set<String>.Refusal.characters("\u{212A}o")) { try Test.cased("\u{212A}o") }
        #expect(throws: Set<String>.Refusal.characters("É")) { try Test.cased("É") }
    }

    @Test
    func `fold(count:characters:absent:) calls the function of its case`() {
        func name(_ refusal: Set<String>.Refusal) -> String {
            refusal.fold(count: { "count \($0)" }, characters: { "characters \($0)" }, absent: { "absent \($0)" })
        }
        #expect(name(.count(3)) == "count 3")
        #expect(name(.characters("n1")) == "characters n1")
        #expect(name(.absent("xx")) == "absent xx")
    }
}
