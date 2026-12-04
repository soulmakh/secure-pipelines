#!/usr/bin/env bash
set -euo pipefail
command -v opa >/dev/null
command -v conftest >/dev/null
test -f policy/deployment.rego
test -f policy/deployment_test.rego
test -f testdata/cases.json
opa check --strict policy
opa test policy testdata/cases.json \
  --fail-on-empty -v
