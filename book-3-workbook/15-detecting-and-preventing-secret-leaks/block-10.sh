#!/usr/bin/env bash
set -euo pipefail
repo=$(git rev-parse --show-toplevel)
cd "$repo"
command -v gitleaks >/dev/null ||
  { echo 'gitleaks not found' >&2; exit 1; }
snapshot=$(mktemp -d)
trap 'rm -rf -- "$snapshot"' EXIT
git checkout-index --all --prefix "$snapshot/"
