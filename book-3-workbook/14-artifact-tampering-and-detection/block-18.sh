cosign verify \
  --key "$lab_dir/lab-signing.pub" \
  --allow-http-registry \
  --insecure-ignore-tlog=true \
  "$image@$approved_digest" \
  > evidence/verification.json
