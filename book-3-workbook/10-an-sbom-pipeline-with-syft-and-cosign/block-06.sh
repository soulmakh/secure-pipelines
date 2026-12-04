docker buildx build \
  --platform linux/amd64 \
  --build-arg BASE_IMAGE="$BASE_IMAGE" \
  --provenance=false --push \
  --tag "$IMAGE:lab-a" \
  --metadata-file build.json .
DIGEST=$(jq -er '."containerimage.digest"' build.json)
[[ "$DIGEST" =~ ^sha256:[a-f0-9]{64}$ ]] ||
  echo 'Unexpected digest: stop here' >&2
export DIGEST REF="$IMAGE@$DIGEST"
printf '%s\n' "$REF" > image-ref.txt
