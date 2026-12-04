bash verify-provenance.sh "$REF" > verified-api.json
jq '.[].verificationResult.statement' \
  verified-api.json > statement.json
jq . statement.json
