import Testing

@testable import Standard_Library_Extensions

enum `Bool Tests` {}

extension `Bool Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Bool Tests`.Test.Unit {
    @Test
    func `a truth value counts as one or zero`() {
        #expect(true.int == 1)
        #expect(false.int == 0)
        #expect(Int(true) == 1)
        #expect(Int(false) == 0)
    }

    @Test(arguments: [true, false])
    func `each quantifier takes either branch of an if`(flag: Bool) {
        #expect(Bool.all { if flag { true } else { false } } == flag)
        #expect(Bool.any { if flag { true } else { false } } == flag)
        #expect(Bool.none { if flag { true } else { false } } == !flag)
        #expect(Bool.one { if flag { true } else { false } } == flag)
        #expect(Bool.all { if flag { false } else { true } } == !flag)
        #expect(Bool.any { if flag { false } else { true } } == !flag)
        #expect(Bool.none { if flag { false } else { true } } == flag)
        #expect(Bool.one { if flag { false } else { true } } == !flag)
    }

    @Test
    func `one is held by exactly one true value, wherever it stands`() {
        for first in [true, false] {
            for second in [true, false] {
                for third in [true, false] {
                    let one = Bool.one {
                        first
                        second
                        third
                    }
                    #expect(one == ([first, second, third].count { $0 } == 1))
                }
            }
        }
    }

    @Test
    func `none and one take an optional component, a loop and an availability check`() {
        for flag in [true, false] {
            #expect(Bool.none { if flag { false } } == true)
            #expect(Bool.one { if flag { true } } == flag)
        }
        #expect(Bool.none { for value in [false, true] { value } } == false)
        #expect(Bool.one { for value in [false, true] { value } } == true)
        #expect(Bool.one { for value in [true, true] { value } } == false)
        #expect(Bool.none { if #available(macOS 27, *) { false } } == true)
        #expect(Bool.one { if #available(macOS 27, *) { true } } == true)
    }

    @Test
    func `a bare first component is the identity`() {
        #expect(Bool.Builder.All.buildPartialBlock(first: ()) == true)
        #expect(Bool.Builder.`Any`.buildPartialBlock(first: ()) == false)
        #expect(Bool.Builder.None.buildPartialBlock(first: ()) == true)
        #expect(Bool.Builder.One.buildPartialBlock(first: ()) == .none)
    }
}
