# cardinal

Use this package when you need a count that can never be negative, and want arithmetic on it to say what happens at the edges.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/cardinal", branch: "main")`
- `.product(name: "Cardinal", package: "cardinal")`
- `.product(name: "Cardinal Test Support", package: "cardinal")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Cardinal` (library)
- `Cardinal Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Cardinal

- `Cardinal` (struct)
- `Cardinal.AtomicRepresentation` (typealias)
- `Cardinal.Bounds` (enum)
- `Cardinal.Error` (enum)
- `Cardinal.Range` (protocol)
- `Cardinal.Underlying` (typealias)

### Cardinal_Test_Support

- `Cardinal.Laws` (enum)

## Laws

- `Cardinal.Laws.bounds(_:decide:)`
- `Cardinal.Laws.carrier(_:addsAndSubtractsAsItsCardinal:)`
- `Cardinal.Laws.continues(_:afterOnlyBelowItsMaximum:)`
