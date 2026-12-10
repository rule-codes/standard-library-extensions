import Testing

@testable import Standard_Library_Extensions

enum `Set Tests` {}

extension `Set Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Set Tests`.Test.Unit {
    @Test
    func `partition splits set correctly`() {
        let numbers: Set = [1, 2, 3, 4, 5, 6]
        let (evens, odds) = numbers.partition(where: { $0.isMultiple(of: 2) })

        #expect(evens == [2, 4, 6])
        #expect(odds == [1, 3, 5])
    }

    @Test
    func `partition on empty set returns empty sets`() {
        let empty: Set<Int> = []
        let (satisfying, failing) = empty.partition(where: { $0 > 0 })

        #expect(satisfying.isEmpty)
        #expect(failing.isEmpty)
    }

    @Test
    func `partition where all satisfy returns full and empty`() {
        let numbers: Set = [2, 4, 6, 8]
        let (evens, odds) = numbers.partition(where: { $0.isMultiple(of: 2) })

        #expect(evens == numbers)
        #expect(odds.isEmpty)
    }

    @Test
    func `partition where none satisfy returns empty and full`() {
        let numbers: Set = [1, 3, 5, 7]
        let (evens, odds) = numbers.partition(where: { $0.isMultiple(of: 2) })

        #expect(evens.isEmpty)
        #expect(odds == numbers)
    }

    @Test
    func `partition creates disjoint sets`() {
        let numbers: Set = [1, 2, 3, 4, 5]
        let (satisfying, failing) = numbers.partition(where: { $0 > 3 })

        #expect(satisfying.isDisjoint(with: failing))

        #expect(satisfying.union(failing) == numbers)
    }
}
