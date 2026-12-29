# io

Use this package when a domain package (files, sockets, servers, raw descriptors) needs one value that carries its I/O operations as a struct of @Sendable closures, together with the executor that work runs on, so that callers can swap in a live or fake implementation.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/io", branch: "main")`
- `.product(name: "IO", package: "io")`
- `.product(name: "IO Test Support", package: "io")`

Module `IO` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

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
