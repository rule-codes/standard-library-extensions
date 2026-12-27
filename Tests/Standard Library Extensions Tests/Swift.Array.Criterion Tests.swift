import Standard_Library_Extensions
import Testing

@Suite
struct `Swift.Array.Criterion Tests` {
    struct Row: Equatable {
        var letter: String
        var number: Int
        var position: Int
    }

    static let rows: [Row] = {
        var state: UInt64 = 11
        return (0..<200).map { position in
            state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
            return Row(letter: ["a", "b", "c"][Int(state >> 40) % 3], number: Int(state >> 50) % 4, position: position)
        }
    }()

    @Test
    func `The first key that differs decides`() {
        let expected = Self.rows.sorted {
            ($0.letter, -$0.number, $0.position) < ($1.letter, -$1.number, $1.position)
        }
        #expect(Self.rows.sorted(by: .ascending(\.letter), .descending(\.number)) == expected)
        var sorted = Self.rows
        sorted.sort(by: .ascending(\.letter), .descending(\.number))
        #expect(sorted == expected)
    }

    @Test
    func `Rows with all keys equal keep their order in both directions`() {
        for sorted in [Self.rows.sorted(by: .ascending(\.letter)), Self.rows.sorted(by: .descending(\.letter))] {
            for letter in ["a", "b", "c"] {
                #expect(sorted.filter { $0.letter == letter } == Self.rows.filter { $0.letter == letter })
            }
        }
        #expect(Self.rows.sorted(by: .ascending { _ in 0 }, .descending { _ in 0 }) == Self.rows)
    }

    @Test
    func `A later key does not overrule a descending one`() {
        let pairs = [(1, 0), (2, 1), (3, 2), (2, 0), (1, 1)]
        let sorted = pairs.sorted(by: .descending(\.0), .ascending(\.1))
        #expect(sorted.map(\.0) == [3, 2, 2, 1, 1])
        #expect(sorted.map(\.1) == [2, 0, 1, 0, 1])
    }

    @Test
    func `One key gives what sorting by it gives`() {
        #expect([3, 1, 2].sorted(by: .ascending { $0 }) == [1, 2, 3])
        #expect([3, 1, 2].sorted(by: .descending { $0 }) == [3, 2, 1])
        #expect([Int]().sorted(by: .ascending { $0 }).isEmpty)
    }

    @Test
    func `A later key is not read where an earlier one decides`() {
        var reads = 0
        let sorted = [2, 1, 3].sorted(
            by: .ascending { $0 },
            .ascending { number in
                reads += 1
                return number
            }
        )
        #expect(sorted == [1, 2, 3])
        #expect(reads == 0)
    }
}
