mkdir -m 700 ../signature-keys
(cd ../signature-keys && cosign generate-key-pair)
cosign sign --yes \
  --key ../signature-keys/cosign.key "$REF"
cosign verify \
  --key ../signature-keys/cosign.pub "$REF"
