jq '{version: .spdxVersion,
  creators: .creationInfo.creators,
  packages: (.packages | length)}' sbom.spdx.json
jq -r '.packages[] |
  [.name, (.versionInfo // "no version")] | @tsv' \
  sbom.spdx.json > packages.tsv
sed -n '1,20p' packages.tsv
