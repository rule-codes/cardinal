# cardinal

Use this package when you need a count that can never be negative, and want arithmetic on it to say what happens at the edges.

Class: atom.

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

## Laws

- `Cardinal.Laws.bounds(_:decide:)`
- `Cardinal.Laws.carrier(_:addsAndSubtractsAsItsCardinal:)`
- `Cardinal.Laws.continues(_:afterOnlyBelowItsMaximum:)`
