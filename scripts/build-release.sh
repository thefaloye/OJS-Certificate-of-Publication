#!/usr/bin/env bash
# Builds the OJS plugin archives into dist/.
# OJS requires the archive's top-level folder to match the plugin folder name.
set -euo pipefail

cd "$(dirname "$0")/.."
PLUGIN=bijphgrPublicationCertificate
[ -f "$PLUGIN/version.xml" ] || { echo "missing $PLUGIN/version.xml" >&2; exit 1; }

VERSION=$(sed -n 's:.*<release>\(.*\)</release>.*:\1:p' "$PLUGIN/version.xml" | head -n1)
[ -n "$VERSION" ] || { echo "could not read <release> from version.xml" >&2; exit 1; }
VERSION=${VERSION%.0}   # 1.2.1.0 -> 1.2.1

mkdir -p dist
rm -f "dist/$PLUGIN-$VERSION.tar.gz" "dist/$PLUGIN-$VERSION.zip"

tar --exclude='.DS_Store' -czf "dist/$PLUGIN-$VERSION.tar.gz" "$PLUGIN"
if command -v zip >/dev/null 2>&1; then
  zip -qr "dist/$PLUGIN-$VERSION.zip" "$PLUGIN" -x '*.DS_Store'
else
  echo "zip not found; skipped the .zip (the .tar.gz is what OJS needs)" >&2
fi

# Sanity check: first entry must be the plugin folder.
first=$(tar -tzf "dist/$PLUGIN-$VERSION.tar.gz" | sed -n 1p)
case "$first" in "$PLUGIN"/*) ;; *) echo "unexpected archive layout: $first" >&2; exit 1;; esac

echo "Built:"; ls -1 dist/
