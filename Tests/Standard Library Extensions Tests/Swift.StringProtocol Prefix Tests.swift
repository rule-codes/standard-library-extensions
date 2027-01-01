import Testing

@testable import Standard_Library_Extensions

enum `StringProtocol Prefix Tests` {}

extension `StringProtocol Prefix Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `StringProtocol Prefix Tests`.Test.Unit {
    @Test
    func `removing(prefix:) gives the rest or nothing`() {
        #expect("list_abc".removing(prefix: "list_") == "abc")
        #expect("#tag".removing(prefix: "#") == "tag")
        #expect("#".removing(prefix: "#")?.isEmpty == true)
        #expect("abc".removing(prefix: "list_") == nil)
        #expect(String.removing("xy", prefix: "") == "xy")
    }

    @Test
    func `uppercased(.first) touches only the first character`() {
        #expect("weekly".uppercased(.first) == "Weekly")
        #expect("Weekly".uppercased(.first) == "Weekly")
        #expect("".uppercased(.first).isEmpty)
        #expect("éa".uppercased(.first) == "Éa")
        #expect(Substring("ab cD").uppercased(.first) == "Ab cD")
    }

    @Test
    func `lowercased(.first) lowers only the first character`() {
        #expect("Reminder".lowercased(.first) == "reminder")
        #expect("URLRequest".lowercased(.first) == "uRLRequest")
        #expect("".lowercased(.first).isEmpty)
    }

    @Test
    func `lowercased(.word) lowers a leading acronym but keeps the next word's capital`() {
        #expect("Reminder".lowercased(.word) == "reminder")
        #expect("URLRequest".lowercased(.word) == "urlRequest")
        #expect("URL".lowercased(.word) == "url")
        #expect("iPhone".lowercased(.word) == "iPhone")
        #expect("RemindersList".lowercased(.word) == "remindersList")
        #expect("".lowercased(.word).isEmpty)
    }

    @Test
    func `uppercased(.word) raises the leading lowercase run`() {
        #expect("urlRequest".uppercased(.word) == "URLRequest")
        #expect("request".uppercased(.word) == "REQUEST")
        #expect("Request".uppercased(.word) == "Request")
        #expect("".uppercased(.word).isEmpty)
    }

    @Test
    func `replacing(where:) asks each place with what stands before and after it`() {
        #expect("A.B AB".replacing("A", with: "C") { before, after in before.isEmpty && after.first == "." } == "C.B AB")
        #expect("aaa".replacing("a", with: "b") { before, _ in before != "b" } == "bab")
        #expect(Substring("abc").replacing("", with: "x") { _, _ in true } == "abc")
    }
}
