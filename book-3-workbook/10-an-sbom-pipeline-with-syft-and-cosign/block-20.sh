jq 'del(.packages[] | select(.name == "busybox"))' \
  received.spdx.json > incomplete.spdx.json
if jq -e -f check-sbom.jq incomplete.spdx.json; then
  echo 'ERROR: known omission accepted' >&2
  exit 1
fi
