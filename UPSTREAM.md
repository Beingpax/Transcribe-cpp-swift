# Upstream provenance

This package mirrors the official Swift bindings from
[`handy-computer/transcribe.cpp`](https://github.com/handy-computer/transcribe.cpp).

- Package release: `0.2.0-dev.856d7c1`
- Runtime version: `0.2.0`
- Source commit: `856d7c10a1a864b900e066b7c9801edf373f5148`
- Source commit message: `Add -o/--output flag to write transcription text to a file (#113)`
- Swift sources: `bindings/swift/Sources/TranscribeCpp`
- Swift tests: `bindings/swift/Tests/TranscribeCppTests`
- Release asset: `TranscribeCpp.xcframework.zip`
- Asset checksum: `0852780af34c0d36aebc5379360ba323935c0ad1fa90bebaa1cca44f9c61e615`

The framework was built from that commit with:

```bash
TRANSCRIBE_XCFRAMEWORK_SLICES=macos ./scripts/ci/build_xcframework.sh
```

The Swift sources, tests, and license files are copied unchanged. The package
manifest replaces the local binary path with the checksummed GitHub release
asset and omits upstream examples.
