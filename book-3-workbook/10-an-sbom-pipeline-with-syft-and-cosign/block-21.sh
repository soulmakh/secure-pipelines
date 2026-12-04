if cosign verify-attestation \
  --key ../sbom-keys/cosign.pub \
  --type slsaprovenance1 "$REF"; then
  echo 'ERROR: wrong predicate type accepted' >&2
fi
