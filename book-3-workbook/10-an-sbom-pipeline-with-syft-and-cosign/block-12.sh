cosign attest --yes \
  --key ../sbom-keys/cosign.key \
  --type spdxjson \
  --predicate sbom.spdx.json \
  "$REF"
