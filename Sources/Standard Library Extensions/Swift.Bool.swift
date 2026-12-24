extension Swift.Bool {

    @inlinable
    public static func all(@Builder.All _ builder: () -> Bool) -> Bool {
        builder()
    }

    @inlinable
    public static func any(@Builder.`Any` _ builder: () -> Bool) -> Bool {
        builder()
    }

    @inlinable
    public static func one(@Builder.One _ builder: () -> Bool) -> Bool {
        builder()
    }

    @inlinable
    public static func none(@Builder.None _ builder: () -> Bool) -> Bool {
        builder()
    }
}

extension Swift.Bool {

    @inlinable
    @_disfavoredOverload
    public var int: Int { self ? 1 : 0 }
}
