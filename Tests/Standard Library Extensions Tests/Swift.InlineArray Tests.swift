import Standard_Library_Extensions
import Testing

@Suite struct `Swift.InlineArray Tests` {
    @Test
    func `A sequence of as many elements fills the array in order`() throws {
        let three = try #require([3 of String](["a", "b", "c"].lazy.map { $0 + $0 }))
        #expect(three[0] == "aa" && three[1] == "bb" && three[2] == "cc")
        #expect([0 of Int](EmptyCollection<Int>()) != nil)
    }

    @Test(arguments: [0, 1, 2, 4, 5])
    func `A sequence of fewer or more elements makes no array`(count: Int) {
        #expect([3 of Int](0..<count) == nil)
        #expect([3 of String](repeatElement("a", count: count)) == nil)
    }

    @Test
    func `A sequence with an element makes no empty array`() {
        #expect([0 of Int](CollectionOfOne(1)) == nil)
    }
}
