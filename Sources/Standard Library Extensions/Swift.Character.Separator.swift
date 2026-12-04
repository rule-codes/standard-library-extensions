extension Swift.Character {

    /// The four ASCII information separators, from the smallest unit of data to the largest.
    public enum Separator {}
}

extension Swift.Character.Separator {

    /// U+001F, ASCII US.
    public static let unit: Character = "\u{1F}"

    /// U+001E, ASCII RS.
    public static let record: Character = "\u{1E}"

    /// U+001D, ASCII GS.
    public static let group: Character = "\u{1D}"

    /// U+001C, ASCII FS.
    public static let file: Character = "\u{1C}"
}

extension Swift.Character {

    @available(*, deprecated, renamed: "Separator.unit")
    public static var unitSeparator: Character { Separator.unit }

    @available(*, deprecated, renamed: "Separator.record")
    public static var recordSeparator: Character { Separator.record }

    @available(*, deprecated, renamed: "Separator.group")
    public static var groupSeparator: Character { Separator.group }

    @available(*, deprecated, renamed: "Separator.file")
    public static var fileSeparator: Character { Separator.file }
}
