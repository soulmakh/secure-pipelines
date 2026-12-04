if PROOF_SOURCE=oci EXPECTED_REPO='other-account/example' \
  bash verify-provenance.sh "$REF"; then
  echo 'ERROR: wrong repository accepted' >&2
  exit 1
fi
