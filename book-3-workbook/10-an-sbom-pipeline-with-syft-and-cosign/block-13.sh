#!/usr/bin/env bash
set -euo pipefail
: "${IMAGE:?approved image repository required}"
: "${KEY:?approved public key required}"
ref=${1:?candidate digest reference required}
case "$ref" in
  "$IMAGE"@sha256:*) ;;
  *) echo 'Rejected image reference' >&2; exit 1 ;;
esac
digest=${ref##*@}
[[ "$digest" =~ ^sha256:[a-f0-9]{64}$ ]]
cosign verify-attestation \
  --key "$KEY" --type spdxjson \
  "$ref" > verified-envelopes.jsonl
