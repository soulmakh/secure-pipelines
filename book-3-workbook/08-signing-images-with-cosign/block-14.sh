printf '%s\n' 'Unsigned teaching artifact.' > message.txt
docker buildx build --platform linux/amd64 \
  --provenance=false --push \
  --tag "$IMAGE:unsigned-test" \
  --metadata-file unsigned.json .
OTHER=$(jq -er '."containerimage.digest"' unsigned.json)
test "$OTHER" != "$DIGEST" ||
  echo 'Digests are identical: stop here' >&2
if bash verify.sh "$IMAGE@$OTHER"; then
  echo 'ERROR: unsigned artifact accepted' >&2
  exit 1
fi
