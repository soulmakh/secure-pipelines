#!/usr/bin/env bash
set -euo pipefail
file=${1:?Workflow file required}
test -f "$file" ||
  { echo 'Workflow file not found' >&2; exit 1; }
test -f zizmor.yml ||
  { echo 'zizmor.yml not found' >&2; exit 1; }
actionlint "$file"
zizmor --offline --no-ignores --config zizmor.yml "$file"
