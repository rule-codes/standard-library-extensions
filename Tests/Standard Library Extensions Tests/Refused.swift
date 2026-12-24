struct Refused: Swift.Error, Equatable {}

extension Refused {
    static func always(_: Int) throws(Refused) -> Bool { throw Refused() }

    static func always(_: Int, _: Int) throws(Refused) -> Bool { throw Refused() }

    static func caught<Value>(_ body: () throws(Refused) -> Value) -> Refused? {
        do throws(Refused) {
            _ = try body()
            return nil
        } catch {
            return error
        }
    }
}
