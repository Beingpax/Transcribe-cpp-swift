# TranscribeCpp for Swift

Swift Package Manager distribution of the official Swift bindings for
[transcribe.cpp](https://github.com/handy-computer/transcribe.cpp).

This package is currently used by
[VoiceInk](https://github.com/Beingpax/VoiceInk) for local Cohere Transcribe
inference. It supports any compatible model implemented by transcribe.cpp;
model downloads are managed by the consuming application.

## Installation

Add this package in Xcode:

```text
https://github.com/Beingpax/Transcribe-cpp-swift.git
```

Select the exact version `0.2.0-dev.856d7c1` and add the `TranscribeCpp`
product to your target.

Or add it to `Package.swift`:

```swift
.package(
    url: "https://github.com/Beingpax/Transcribe-cpp-swift.git",
    exact: "0.2.0-dev.856d7c1"
)
```

```swift
.product(name: "TranscribeCpp", package: "transcribe-cpp-swift")
```

## Usage

```swift
import TranscribeCpp

let model = try Model(
    path: modelPath,
    options: ModelOptions(backend: .metal)
)
let session = try model.session()
let result = try await session.run(samples)
print(result.text)
```

Input audio must be mono 16 kHz `Float` PCM. This release supports macOS 13+
on Apple Silicon and Intel.

## Version

- Package: `0.2.0-dev.856d7c1`
- Native runtime: `0.2.0`
- Upstream commit: `856d7c10a1a864b900e066b7c9801edf373f5148`

See [UPSTREAM.md](UPSTREAM.md) for provenance. This is an unofficial package
and can be replaced when transcribe.cpp publishes its official Swift package.
