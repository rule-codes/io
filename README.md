# io

Use this package when a domain package (files, sockets, servers, raw descriptors) needs one value that carries its I/O operations as a struct of @Sendable closures, together with the runner that holds the actor its work runs on and its shutdown, so that callers can swap in a live or fake implementation.

Class: atom.

## Products

- `IO` (library)
- `IO Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IO

- `IO` (struct)
- `IO.Runner` (struct)
