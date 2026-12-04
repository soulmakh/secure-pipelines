mkdir -p evidence
(
  cd evidence
  gh attestation download "oci://$REF" \
    --repo "$EXPECTED_REPO"
)
