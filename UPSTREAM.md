# Upstream provenance

This package mirrors the official Swift bindings from
[`handy-computer/transcribe.cpp`](https://github.com/handy-computer/transcribe.cpp).

- Runtime version: `0.6.0`
- Source tag: `v0.6.0`
- Source commit: `fcdf11ce393741db1bf7a84c9d3b6d74c6684866`
- Source commit message: `Add Cohere Transcribe 2 (cohere_v2), release 0.6.0 (#318)`
- Swift sources: `bindings/swift/Sources/TranscribeCpp`
- Swift tests: `bindings/swift/Tests/TranscribeCppTests`
- Binary: the official `TranscribeCpp.xcframework.zip` from the upstream
  [`v0.6.0` release](https://github.com/handy-computer/transcribe.cpp/releases/tag/v0.6.0)
- Asset checksum: `f28118bb9223a5165319fff039af5ba0c8d645b55840ea9644c7d9ca88363ccd`

The Swift sources, tests, and license files are copied unchanged. The package
manifest replaces the local binary path with the upstream release asset,
keeps upstream's macOS 13 and iOS 16 platforms, and omits upstream examples.
