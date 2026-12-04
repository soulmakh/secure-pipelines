printf '%s\n' 'Unattested teaching artifact.' > message.txt
docker buildx build --platform linux/amd64 \
  --provenance=false --push \
  --tag "$IMAGE:unattested-test" \
  --metadata-file unattested.json .
OTHER=$(jq -er '."containerimage.digest"' unattested.json)
test "$OTHER" != "$DIGEST" ||
  echo 'Digests are identical: stop here' >&2
if bash verify-provenance.sh "$IMAGE@$OTHER"; then
  echo 'ERROR: unattested artifact accepted' >&2
fi
git checkout -- message.txt
