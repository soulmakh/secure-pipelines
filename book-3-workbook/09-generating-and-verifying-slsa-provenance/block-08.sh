mode=${PROOF_SOURCE:-api}
extra=()
case "$mode" in
  api) ;;
  oci) extra+=(--bundle-from-oci) ;;
  *) echo 'Rejected evidence source' >&2; exit 1 ;;
esac
gh attestation verify "oci://$ref" \
  --repo "$EXPECTED_REPO" \
  --cert-identity "$identity" \
  --source-ref refs/heads/main \
  --source-digest "$EXPECTED_COMMIT" \
  --deny-self-hosted-runners \
  --predicate-type https://slsa.dev/provenance/v1 \
  --format json "${extra[@]}"
