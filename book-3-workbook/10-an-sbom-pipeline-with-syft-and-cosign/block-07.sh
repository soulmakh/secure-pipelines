syft "$REF" --from registry \
  --platform linux/amd64 --scope squashed \
  -o syft-json=sbom.syft.json \
  -o spdx-json@2.3=sbom.spdx.json \
  -o cyclonedx-json@1.6=sbom.cdx.json
