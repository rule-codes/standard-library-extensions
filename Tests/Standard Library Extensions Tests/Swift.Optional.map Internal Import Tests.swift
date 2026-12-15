internal import Standard_Library_Extensions
import Testing

@inlinable
func incremented(_ x: Int?) -> Int? { x.map { $0 + 1 } }

extension `Optional Tests`.Test.Unit {
    @Test
    func `an inlinable call of map under an internal import resolves to the standard library's map`() {
        #expect(incremented(1) == 2)
        #expect(incremented(nil) == nil)
    }
}
