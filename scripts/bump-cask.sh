#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 <cask-name> <new-version> [sha256]" >&2
  echo "Example: $0 quotabar 1.1.0" >&2
  exit 1
}

[[ $# -lt 2 || $# -gt 3 ]] && usage

CASK="$1"
VERSION="${2#v}"
SHA="${3:-}"

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CASK_FILE="${ROOT_DIR}/Casks/${CASK}.rb"

if [[ ! -f "$CASK_FILE" ]]; then
  echo "Error: Cask file not found: $CASK_FILE" >&2
  exit 1
fi

if [[ -z "$SHA" ]]; then
  URL_TEMPLATE="$(sed -nE 's/^[[:space:]]*url[[:space:]]+"([^"]+)"/\1/p' "$CASK_FILE" | head -n 1)"
  if [[ -z "$URL_TEMPLATE" ]]; then
    echo "Error: Could not extract url from $CASK_FILE" >&2
    exit 1
  fi
  URL="${URL_TEMPLATE//\#\{version\}/$VERSION}"
  echo "Fetching $URL to compute SHA-256..."
  SHA="$(curl -fsSL "$URL" | shasum -a 256 | awk '{print $1}')"
fi

ruby -e '
  path, ver, sha = ARGV
  content = File.read(path)
  content.sub!(/^\s*version\s+"[^"]+"/, "  version \"#{ver}\"")
  content.sub!(/^\s*sha256\s+"[^"]+"/, "  sha256 \"#{sha}\"")
  File.write(path, content)
' "$CASK_FILE" "$VERSION" "$SHA"

echo "Updated ${CASK_FILE}:"
echo "  version: ${VERSION}"
echo "  sha256:  ${SHA}"
