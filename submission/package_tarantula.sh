#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SOURCE_REL="commons-validator/src/main/java/org/apache/commons/validator/tools/TarantulaAnalyzer.java"
SOURCE_PATH="$REPO_ROOT/$SOURCE_REL"

if [[ ! -f "$SOURCE_PATH" ]]; then
  echo "Could not locate $SOURCE_REL relative to $REPO_ROOT" >&2
  exit 1
fi

OUTPUT_PATH="${1:-$SCRIPT_DIR/tarantula-source.zip}"
OUTPUT_DIR="$(dirname "$OUTPUT_PATH")"
mkdir -p "$OUTPUT_DIR"

TMP_OUTPUT="$OUTPUT_PATH.incomplete"
rm -f "$TMP_OUTPUT"

pushd "$REPO_ROOT/commons-validator/src/main/java" >/dev/null
zip -q "$TMP_OUTPUT" org/apache/commons/validator/tools/TarantulaAnalyzer.java
popd >/dev/null

mv "$TMP_OUTPUT" "$OUTPUT_PATH"

echo "Created $OUTPUT_PATH"

