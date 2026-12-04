jq -S . sbom.spdx.json > original.normalized.json
jq -S . received.spdx.json > received.normalized.json
cmp original.normalized.json received.normalized.json
