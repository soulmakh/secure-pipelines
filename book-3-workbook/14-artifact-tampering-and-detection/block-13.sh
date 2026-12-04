#!/usr/bin/env bash
set -euo pipefail
image=${1:?Repository reference required}
expected_file=${2:?Expected digest file required}
if ! expected=$(cat "$expected_file"); then
  printf 'Cannot read approved digest\n' >&2
  exit 2
fi
if [[ ! "$expected" =~ ^sha256:[a-f0-9]{64}$ ]]; then
  printf 'Invalid approved digest\n' >&2
  exit 2
fi
