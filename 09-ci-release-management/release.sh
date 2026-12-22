#!/usr/bin/env bash
# Print the next patch version based on the latest vX.Y.Z git tag.
set -euo pipefail

latest="$(git describe --tags --abbrev=0 2>/dev/null || echo v0.0.0)"
version="${latest#v}"
IFS='.' read -r major minor patch <<< "$version"
echo "v${major}.${minor}.$((patch + 1))"
