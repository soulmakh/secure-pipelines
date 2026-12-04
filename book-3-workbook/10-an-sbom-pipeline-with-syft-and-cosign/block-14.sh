jq -s 'map(.payload | @base64d | fromjson)' \
  verified-envelopes.jsonl > statements.json
jq -e 'length == 1' statements.json > /dev/null
jq '.[0].predicate' statements.json > received.spdx.json
jq -e -f check-sbom.jq received.spdx.json
