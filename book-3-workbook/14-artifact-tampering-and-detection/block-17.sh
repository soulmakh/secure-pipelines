cosign generate-key-pair \
  --output-key-prefix "$lab_dir/lab-signing"
cosign sign --yes \
  --key "$lab_dir/lab-signing.key" \
  --allow-http-registry \
  --tlog-upload=false \
  "$image@$approved_digest"
