set -euo pipefail
: "${SCAN_REPO:?Repository required}"
: "${TRUSTED_RULES:?Approved rules required}"
: "${TRUSTED_IGNORES:?Approved ignore file required}"
git -C "$SCAN_REPO" rev-parse --git-dir >/dev/null
test -f "$TRUSTED_RULES"
test -f "$TRUSTED_IGNORES"
gitleaks git "$SCAN_REPO" --log-opts='--all' \
  --config "$TRUSTED_RULES" \
  --gitleaks-ignore-path "$TRUSTED_IGNORES" \
  --ignore-gitleaks-allow \
  --redact=100 --exit-code 1
