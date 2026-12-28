#!/bin/bash
set -euo pipefail

mkdir -p dist
echo running /usr/local/bundle/bin/fpm --package dist "$@"
echo
OUTPUT=$(/usr/local/bundle/bin/fpm --package dist "$@" | tee /dev/stderr)
echo
PKG_PATH=$(echo "$OUTPUT" | sed -n 's/.*path: *"\([^"]*\)".*/\1/p' | tail -n 1)
if [ -n "$PKG_PATH" ] && [ -n "${GITHUB_OUTPUT:-}" ]; then
	echo "package-path=$PKG_PATH" >>"$GITHUB_OUTPUT"
else
	echo "No package path detected"
	exit 1
fi
