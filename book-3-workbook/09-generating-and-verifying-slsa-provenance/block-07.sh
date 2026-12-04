#!/usr/bin/env bash
set -euo pipefail
: "${EXPECTED_REPO:?approved repository required}"
: "${EXPECTED_COMMIT:?approved commit required}"
: "${IMAGE:?approved image repository required}"
ref=${1:?candidate reference required}
case "$ref" in
  "$IMAGE"@sha256:*) ;;
  *) echo 'Rejected reference' >&2; exit 1 ;;
esac
digest=${ref##*@}
[[ "$digest" =~ ^sha256:[a-f0-9]{64}$ ]]
[[ "$EXPECTED_COMMIT" =~ ^[a-f0-9]{40}$ ]]
identity="https://github.com/$EXPECTED_REPO"
identity+="/.github/workflows/provenance.yml"
identity+='@refs/heads/main'
