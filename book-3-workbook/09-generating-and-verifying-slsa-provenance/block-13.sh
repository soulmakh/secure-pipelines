BAD_COMMIT=$(printf '%040d' 0)
if EXPECTED_COMMIT="$BAD_COMMIT" \
  bash verify-provenance.sh "$REF"; then
  echo 'ERROR: wrong source revision accepted' >&2
  exit 1
fi
