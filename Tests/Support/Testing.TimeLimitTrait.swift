public import Testing

#if os(Windows)
    internal import WinSDK
#elseif os(Linux)
    internal import Glibc
#elseif os(Android)
    internal import Android
#else
    internal import Darwin
#endif

extension Testing::Trait where Self == Testing::TimeLimitTrait {

    public static var hang: Self {
        .hang(factor: .environment("TEST_LIMIT_FACTOR"))
    }
}

extension Testing::TimeLimitTrait {

    package static func hang(factor: Swift::String?) -> Self {
        guard let factor = factor.flatMap({ Swift::UInt8($0) }), factor > 0 else { return .timeLimit(.minutes(10)) }
        return .timeLimit(.minutes(10 * Swift::Int(factor)))
    }
}

extension Swift::String? {

    fileprivate static func environment(_ name: Swift::String) -> Self {
        #if os(Windows)
            var value = [CHAR](repeating: 0, count: 16)
            let length = unsafe value.withUnsafeMutableBufferPointer { buffer in
                unsafe GetEnvironmentVariableA(name, buffer.baseAddress, DWORD(buffer.count))
            }
            guard length < value.count else { return nil }
            return Swift::String(decoding: value.prefix(Swift::Int(length)).map { Swift::UInt8(bitPattern: $0) }, as: Swift::UTF8.self)
        #else
            return unsafe getenv(name).map { unsafe Swift::String(cString: $0) }
        #endif
    }
}
