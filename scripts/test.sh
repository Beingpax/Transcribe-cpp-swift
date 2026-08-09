#!/usr/bin/env bash

set -euo pipefail

swift build --build-tests

PRODUCTS_DIR="$(swift build --show-bin-path)"
SOURCE_FRAMEWORK="$PRODUCTS_DIR/CTranscribe.framework"
STAGED_FRAMEWORKS="$PRODUCTS_DIR/PackageFrameworks"

[[ -d "$SOURCE_FRAMEWORK" ]] || { echo "CTranscribe.framework was not produced" >&2; exit 1; }

mkdir -p "$STAGED_FRAMEWORKS"
rm -rf "$STAGED_FRAMEWORKS/CTranscribe.framework"
ditto "$SOURCE_FRAMEWORK" "$STAGED_FRAMEWORKS/CTranscribe.framework"

swift test --skip-build "$@"
