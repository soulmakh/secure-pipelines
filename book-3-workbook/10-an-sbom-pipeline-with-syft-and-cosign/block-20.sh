mkdir -m 700 ../other-keys
(cd ../other-keys && cosign generate-key-pair)
if KEY=../other-keys/cosign.pub \
  bash consume-sbom.sh "$REF"; then
  echo 'ERROR: unexpected key accepted' >&2
fi
