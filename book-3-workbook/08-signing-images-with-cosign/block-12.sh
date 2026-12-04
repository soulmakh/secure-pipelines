if EXPECTED_REPO='unrelated-account/unrelated-repository' \
  bash verify.sh "$REF"; then
  echo 'ERROR: unexpected identity accepted' >&2
  exit 1
fi
