crane --insecure mutate \
  "$image@$approved_digest" \
  --label lab.state=modified \
  --tag "$image:metadata"
crane --insecure manifest "$image:metadata" \
  > evidence/metadata-manifest.json
