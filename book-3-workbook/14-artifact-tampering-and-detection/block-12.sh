jq '.config.digest, [.layers[].digest]' \
  evidence/approved-manifest.json
jq '.config.digest, [.layers[].digest]' \
  evidence/metadata-manifest.json
