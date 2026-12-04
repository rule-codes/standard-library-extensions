extension Swift.Bool {

    @inlinable
    public static func all(@All _ builder: () -> Bool) -> Bool {
        builder()
    }

    @inlinable
    public static func any(@`Any` _ builder: () -> Bool) -> Bool {
        builder()
    }

    @inlinable
    public static func one(@One _ builder: () -> Bool) -> Bool {
        builder()
    }

    @inlinable
    public static func none(@None _ builder: () -> Bool) -> Bool {
        builder()
    }
}

extension Swift.Bool {

    @inlinable
    public var int: Int { self ? 1 : 0 }
}
