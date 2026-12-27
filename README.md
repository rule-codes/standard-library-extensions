# standard-library-extensions

Use this package when code needs a convenience the Swift standard library leaves out, and should get it without importing Foundation: result-builder initializers for the standard containers (Swift.Array.Builder, Swift.Dictionary.Builder, Swift.Set.Builder, Swift.String.Builder and their siblings), quantifiers over Bool...

Class: extensions.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main")`
- `.product(name: "Standard Library Extensions", package: "standard-library-extensions")`
- `.product(name: "Standard Library Extensions Span", package: "standard-library-extensions")`
- `.product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions")`

## Products

- `Standard Library Extensions` (library)
- `Standard Library Extensions Span` (library)
- `Standard Library Extensions Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Standard_Library_Extensions

- `Array.Builder` (enum)
- `Array.Criterion` (struct)
- `Array.Sections` (struct)
- `Array.Sections.Index` (typealias)
- `Array.Sections.Section` (struct)
- `Array.Sections.Section.Index` (typealias)
- `ArraySlice.Builder` (enum)
- `Bool.Builder` (enum)
- `Bool.Builder.All` (enum)
- `Bool.Builder.Any` (enum)
- `Bool.Builder.None` (enum)
- `Bool.Builder.One` (enum)
- `Bool.Builder.One.Count` (enum)
- `ClosedRange.Builder` (enum)
- `CollectionOfOne.Builder` (enum)
- `ContiguousArray.Builder` (enum)
- `Dictionary.Builder` (enum)
- `Dictionary.Duplicate` (struct)
- `Optional.Builder` (enum)
- `Range.Builder` (enum)
- `Result.Builder` (enum)
- `Result.Builder.All` (enum)
- `Result.Builder.First` (enum)
- `Set.Builder` (enum)
- `Set.Refusal` (enum)
- `Standard Library Extensions` (enum)
- `String.Builder` (enum)
- `String.Leading` (enum)
- `Substring.Builder` (enum)

### Standard_Library_Extensions_Span

- `RawSpan.Mutable` (typealias)
- `RawSpan.Output` (typealias)
- `Span.Mutable` (typealias)
- `Span.Output` (typealias)
- `Span.Raw` (typealias)

### Standard_Library_Extensions_Test_Support

- `Standard Library Extensions.Laws` (enum)

## Laws

- `` `Standard Library Extensions`.Laws.actor(_:read:write:) ``
- `` `Standard Library Extensions`.Laws.bound(_:) ``
- `` `Standard Library Extensions`.Laws.builders(evaluateEvery:) ``
- `` `Standard Library Extensions`.Laws.dictionary(key:earlier:later:) ``
- `` `Standard Library Extensions`.Laws.element(_:at:) ``
- `` `Standard Library Extensions`.Laws.elements(_:in:) ``
- `` `Standard Library Extensions`.Laws.inverted(_:) ``
- `` `Standard Library Extensions`.Laws.leading(_:) ``
- `` `Standard Library Extensions`.Laws.mean(_:) ``
- `` `Standard Library Extensions`.Laws.member(_:member:replacement:) ``
- `` `Standard Library Extensions`.Laws.move(_:offsets:to:) ``
- `` `Standard Library Extensions`.Laws.optional(first:) ``
- `` `Standard Library Extensions`.Laws.quantifiers(_:) ``
- `` `Standard Library Extensions`.Laws.range(_:_:) ``
- `` `Standard Library Extensions`.Laws.range(of:in:) ``
- `` `Standard Library Extensions`.Laws.result(all:) ``
- `` `Standard Library Extensions`.Laws.result(first:) ``
- `` `Standard Library Extensions`.Laws.set(_:_:) ``
- `` `Standard Library Extensions`.Laws.stream(_:) ``
- `` `Standard Library Extensions`.Laws.string(joining:_:) ``
- `` `Standard Library Extensions`.Laws.unit(_:) ``
