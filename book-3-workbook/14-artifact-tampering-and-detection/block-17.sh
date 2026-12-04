cosign generate-key-pair \
  --output-key-prefix "$lab_dir/lab-signing"
cosign signing-config create \
  --out "$lab_dir/offline-signing.json"
cosign sign --yes \
  --key "$lab_dir/lab-signing.key" \
  --allow-http-registry \
  --signing-config "$lab_dir/offline-signing.json" \
  "$image@$approved_digest"
