#!/usr/bin/env bash
set -euo pipefail
: "${EXPECTED_REPO:?expected repository required}"
: "${IMAGE:?expected image repository required}"
ref=${1:?digest reference required}
case "$ref" in
  "$IMAGE"@sha256:*) ;;
  *) echo 'Rejected image path or format' >&2; exit 1 ;;
esac
digest=${ref##*@}
[[ "$digest" =~ ^sha256:[a-f0-9]{64}$ ]] ||
  { echo 'Rejected digest format' >&2; exit 1; }
identity="https://github.com/$EXPECTED_REPO"
identity+="/.github/workflows/sign.yml@refs/heads/main"
issuer='https://token.actions.githubusercontent.com'
cosign verify \
  --certificate-identity "$identity" \
  --certificate-oidc-issuer "$issuer" \
  "$ref"
