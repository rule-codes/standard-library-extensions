import Testing

@testable import Standard_Library_Extensions

#if canImport(ObjectiveC)
    enum `AutoreleasingUnsafeMutablePointer Tests` {}

    extension `AutoreleasingUnsafeMutablePointer Tests` {
        @Suite struct Test {
            @Suite struct Unit {}
        }
    }

    extension `AutoreleasingUnsafeMutablePointer Tests`.Test.Unit {
        @Test
        func `Placeholder test`() {

        }
    }
#endif
