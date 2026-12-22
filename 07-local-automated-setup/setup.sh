#!/usr/bin/env bash
# Automated local DevOps toolchain setup (Ubuntu/Debian).
# Usage: ./setup.sh [--check]
set -euo pipefail

TOOLS=(git java mvn docker kubectl ansible)
CHECK_ONLY=false
[ "${1:-}" = "--check" ] && CHECK_ONLY=true

missing=()
for tool in "${TOOLS[@]}"; do
  if command -v "$tool" >/dev/null 2>&1; then
    echo "OK      $tool"
  else
    echo "MISSING $tool"
    missing+=("$tool")
  fi
done

if [ "$CHECK_ONLY" = true ]; then
  [ "${#missing[@]}" -eq 0 ] && echo "All tools present." || echo "Missing: ${missing[*]}"
  exit 0
fi

if [ "${#missing[@]}" -gt 0 ]; then
  sudo apt-get update
  # Package names differ from binary names for a few tools.
  sudo apt-get install -y git default-jdk maven docker.io ansible
  echo "kubectl: install from the official Kubernetes apt repo for your version."
fi

echo "--- Versions ---"
git --version; java -version 2>&1 | head -1; mvn -version | head -1
docker --version; kubectl version --client 2>/dev/null | head -1 || true
ansible --version | head -1
