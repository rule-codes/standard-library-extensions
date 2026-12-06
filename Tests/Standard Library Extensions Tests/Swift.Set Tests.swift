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

    @Test
    func `cartesian product produces all pairs`() {
        let a: Set = [1, 2]
        let b: Set = ["x", "y"]
        let result = a.cartesian.product(b)

        #expect(result.count == 4)
        #expect(result.contains(where: { $0 == (1, "x") }))
        #expect(result.contains(where: { $0 == (1, "y") }))
        #expect(result.contains(where: { $0 == (2, "x") }))
        #expect(result.contains(where: { $0 == (2, "y") }))
    }

    @Test
    func `cartesian product with empty set returns empty`() {
        let a: Set = [1, 2]
        let b: Set<String> = []
        let result = a.cartesian.product(b)

        #expect(result.isEmpty)
    }

    @Test
    func `cartesian product count equals product of cardinalities`() {
        let a: Set = [1, 2, 3]
        let b: Set = ["a", "b", "c", "d"]
        let result = a.cartesian.product(b)

        #expect(result.count == a.count * b.count)
    }

    @Test
    func `cartesian square includes all pairs from same set`() {
        let set: Set = [1, 2, 3]
        let result = set.cartesian.square()

        #expect(result.count == 9)
        #expect(result.contains(where: { $0 == (1, 1) }))
        #expect(result.contains(where: { $0 == (1, 2) }))
        #expect(result.contains(where: { $0 == (2, 3) }))
        #expect(result.contains(where: { $0 == (3, 3) }))
    }

    @Test
    func `cartesian square count equals n squared`() {
        let set: Set = [1, 2, 3, 4]
        let result = set.cartesian.square()

        #expect(result.count == set.count * set.count)
    }
}
