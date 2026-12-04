approved_digest=$(crane --insecure digest \
  "$image:release")
printf '%s\n' "$approved_digest" \
  > evidence/approved-digest.txt
crane --insecure manifest \
  "$image@$approved_digest" \
  > evidence/approved-manifest.json
jq . evidence/approved-manifest.json
