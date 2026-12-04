#!/usr/bin/env bash
set -euo pipefail
file=${1:?Workflow file required}
test -f "$file"
test -f zizmor.yml
actionlint "$file"
zizmor --offline --no-ignores --config zizmor.yml "$file"
