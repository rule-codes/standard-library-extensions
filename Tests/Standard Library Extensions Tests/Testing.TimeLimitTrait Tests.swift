import Standard_Library_Extensions_Test_Support
import Testing

@Suite struct `Testing.TimeLimitTrait Tests` {

    @Test(.hang) func `with no factor the limit is ten minutes`() {
        #expect(TimeLimitTrait.hang(factor: nil).timeLimit == .seconds(600))
    }

    @Test(arguments: [("1", 600), ("3", 1800), ("255", 153_000)])
    func `a factor multiplies the ten minutes`(factor: String, seconds: Int) {
        #expect(TimeLimitTrait.hang(factor: factor).timeLimit == .seconds(seconds))
    }

    @Test(arguments: ["", "0", "-3", "2.5", "256", "three"])
    func `a wrong factor leaves the limit at ten minutes`(factor: String) {
        #expect(TimeLimitTrait.hang(factor: factor).timeLimit == .seconds(600))
    }
}
