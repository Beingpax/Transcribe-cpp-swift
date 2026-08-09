#!/usr/bin/env bash

set -euo pipefail

UPSTREAM_DIR="${1:-$HOME/Downloads/TranscribeCppSwift}"
OUTPUT_DIR="${2:-$PWD/release}"
FRAMEWORK="$UPSTREAM_DIR/bindings/swift/build-apple/TranscribeCpp.xcframework"
ARCHIVE="$OUTPUT_DIR/TranscribeCpp.xcframework.zip"

[[ -d "$UPSTREAM_DIR/.git" ]] || { echo "Invalid transcribe.cpp checkout: $UPSTREAM_DIR" >&2; exit 1; }

mkdir -p "$OUTPUT_DIR"
rm -rf "$UPSTREAM_DIR/bindings/swift/build-apple"

(
    cd "$UPSTREAM_DIR"
    TRANSCRIBE_XCFRAMEWORK_SLICES=macos ./scripts/ci/build_xcframework.sh
)

rm -f "$ARCHIVE"
ditto -c -k --sequesterRsrc --keepParent "$FRAMEWORK" "$ARCHIVE"

echo "Upstream commit: $(git -C "$UPSTREAM_DIR" rev-parse HEAD)"
echo "Artifact: $ARCHIVE"
echo "Checksum: $(swift package compute-checksum "$ARCHIVE")"
