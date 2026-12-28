#!/bin/bash
set -euo pipefail

# Properly evaluate argument string so quoted descriptions/flags work
eval "set -- $1"
OUTPUT=$(/usr/local/bundle/bin/fpm "$@" | tee /dev/stderr)
PKG_PATH=$(echo "$OUTPUT" | sed -n 's/.*:path=>"\([^"]*\)".*/\1/p' | tail -n 1)
if [ -n "$PKG_PATH" ] && [ -n "${GITHUB_OUTPUT:-}" ]; then
	echo "package-path=$PKG_PATH" >>"$GITHUB_OUTPUT"
else
	echo "No package path detected"
	exit 1
fi
