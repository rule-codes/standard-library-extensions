extension Swift.Result where Success: Copyable {

    @inlinable
    @_disfavoredOverload
    public var success: Success? {
        guard case .success(let value) = self else { return nil }
        return value
    }

    @inlinable
    @_disfavoredOverload
    public var failure: Failure? {
        guard case .failure(let error) = self else { return nil }
        return error
    }

    @inlinable
    @_disfavoredOverload
    public func zip<OtherSuccess>(
        _ other: Result<OtherSuccess, Failure>
    ) -> Result<(Success, OtherSuccess), Failure> {
        switch (self, other) {
        case (.success(let a), .success(let b)):
            return .success((a, b))

        case (.failure(let error), _):
            return .failure(error)

        case (_, .failure(let error)):
            return .failure(error)
        }
    }

    @inlinable
    @_disfavoredOverload
    public func zip<OtherSuccess, Combined>(
        _ other: Result<OtherSuccess, Failure>,
        with combine: (Success, OtherSuccess) -> Combined
    ) -> Result<Combined, Failure> {
        zip(other).map { combine($0.0, $0.1) }
    }
}

extension Swift.Result where Success: Copyable {

    @inlinable
    public static func first(
        @Builder.First _ builder: () -> Result<Success, Failure>
    ) -> Result<Success, Failure> {
        builder()
    }

    @inlinable
    @_disfavoredOverload
    public static func first(
        @Builder.First _ builder: () -> Result<Success, Failure>?
    ) -> Result<Success, Failure>? {
        builder()
    }

    @inlinable
    public static func all(
        @Builder.All _ builder: () -> Result<[Success], Failure>
    ) -> Result<[Success], Failure> {
        builder()
    }
}
