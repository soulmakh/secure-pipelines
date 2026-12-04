mkdir -m 700 ../signature-keys
cd ../signature-keys
cosign generate-key-pair
cosign sign --yes --key cosign.key "$REF"
cosign verify --key cosign.pub "$REF"
