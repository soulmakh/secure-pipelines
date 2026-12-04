mkdir -m 700 ../sbom-keys
(
  cd ../sbom-keys
  cosign generate-key-pair
)
