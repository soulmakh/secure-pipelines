echo "printf 'Changed build\n'" >> app.sh
docker buildx build --platform linux/amd64 \
  --build-arg BASE_IMAGE="$BASE_IMAGE" \
  --provenance=false --push --tag "$IMAGE:lab-b" \
  --metadata-file build-b.json .
OTHER=$(jq -er '."containerimage.digest"' build-b.json)
if bash consume-sbom.sh "$IMAGE@$OTHER"; then
  echo 'ERROR: unattested subject accepted' >&2
fi
