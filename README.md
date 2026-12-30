# swift-service-context

A fork of [apple/swift-service-context](https://github.com/apple/swift-service-context) 1.5.1: its API over rule.codes' packages. Not affiliated with apple.

The original is the work of apple, under the Apache 2.0 licence, and is available at the link above. Its code in this fork keeps that licence and its notice (`LICENSE-APACHE` and `NOTICE`). rule.codes' own code is under the AGPL 3.0 only, so the package as a whole is under the AGPL 3.0 (`LICENSE`), or under the [commercial licence](https://rule.codes/licence), which is not on sale yet.

The API of Apple's [swift-service-context](https://github.com/apple/swift-service-context) 1.5.1, over rule.codes' [context](https://github.com/rule-codes/context). Apple's package holds no types of its own since they moved to swift-distributed-tracing, and this one takes them from the fork of that package, [swift-distributed-tracing](https://github.com/rule-forks/swift-distributed-tracing).

Code that is written against Apple's library builds against this one when its manifest changes the lines below. The modules are still `ServiceContextModule` and `InstrumentationBaggage`, and Apple's own tests pass against it, unchanged.

| Apple's name | What gives it here |
|---|---|
| `ServiceContext`, `ServiceContextKey`, `AnyServiceContextKey`, `TODOLocation` | the module `ServiceContextModule` of swift-distributed-tracing, re-exported. Its `ServiceContext` is a wrapper that holds a `Context` of context |
| `Baggage`, `BaggageKey`, `AnyBaggageKey`, all deprecated | Apple's typealiases for the names above |

```swift
// Apple's package
.package(url: "https://github.com/apple/swift-service-context", from: "1.5.1")
.product(name: "ServiceContextModule", package: "swift-service-context")

// This fork
.package(url: "https://github.com/rule-forks/swift-service-context", branch: "main")
.product(name: "ServiceContextModule", package: "swift-service-context")
```

A manifest that also takes Apple's swift-distributed-tracing changes that dependency in the same way, to `https://github.com/rule-forks/swift-distributed-tracing`, because the two packages have the same modules.

On Apple platforms the manifest also declares at least version 27 for each platform it builds for, because this package does:

```swift
platforms: [.macOS("27.0"), .iOS("27.0")]
```

SwiftPM names a package by the last part of its URL, which is the upstream's name here, so the `package:` names stay. Where another dependency still takes Apple's package, the root package also sets mirrors for it and for swift-distributed-tracing, and SwiftPM fetches the forks in their place. SwiftPM compares the address as it is written, so each spelling that a dependency uses has a mirror of its own:

```sh
swift package config set-mirror --original https://github.com/apple/swift-service-context --mirror https://github.com/rule-forks/swift-service-context
swift package config set-mirror --original https://github.com/apple/swift-service-context.git --mirror https://github.com/rule-forks/swift-service-context
swift package config set-mirror --original https://github.com/apple/swift-distributed-tracing --mirror https://github.com/rule-forks/swift-distributed-tracing
swift package config set-mirror --original https://github.com/apple/swift-distributed-tracing.git --mirror https://github.com/rule-forks/swift-distributed-tracing
```

A dependency that names a version of Apple's packages then takes the forks' `main` as well, when the root package names that branch for both forks.

A scratch package on Linux with Swift 6.4.4, with a dependency that names Apple's swift-distributed-tracing and swift-service-context, proved these lines on 25 December 2026: with the mirrors it builds and runs, and without them the build does not finish.

On Apple platforms a mirror helps only where the package that takes the original declares version 27 too: SwiftPM refuses a package that depends on one with a higher minimum version than its own. Most libraries declare a lower one, and such a library needs a fork of its own before it can stand beside this one there. Linux has no such limit.

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It builds with Swift 6.4 for Linux and for macOS, iOS, tvOS, watchOS and visionOS 27.

The fork's own tests, in `Fork Tests`, cover the module `InstrumentationBaggage`, which Apple's tests do not reach. They pass against Apple's 1.5.1 too.

No rule.codes package depends on this one.

## Notice

The names, the tests in `Tests` and the code in `Sources` are Apple's and the Swift Service Context project authors', under the Apache 2.0 licence in `LICENSE-APACHE`, with their notice in `NOTICE`. Each file that comes from the upstream keeps its header, and a changed one says so.

## License

- rule.codes' own code: the AGPL 3.0 only (`LICENSE`), or the [commercial licence](https://rule.codes/licence), which is not on sale yet.
- The original's code: the Apache 2.0 licence (`LICENSE-APACHE` and `NOTICE`).
