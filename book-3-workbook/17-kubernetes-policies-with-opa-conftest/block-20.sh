#!/usr/bin/env bash
set -euo pipefail
for tool in opa conftest; do
    command -v "$tool" >/dev/null ||
      { echo "Missing tool: $tool" >&2; exit 1; }
done
for file in policy/deployment.rego \
    policy/deployment_test.rego testdata/cases.json; do
    test -f "$file" ||
      { echo "Missing file: $file" >&2; exit 1; }
done
opa check --strict policy
opa test policy testdata/cases.json \
  --fail-on-empty -v
