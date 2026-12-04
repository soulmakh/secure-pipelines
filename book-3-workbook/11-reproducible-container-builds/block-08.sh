docker buildx build \
  --builder "$builder" --file "$recipe" \
  --platform linux/amd64 \
  --build-arg GO_IMAGE="$GO_IMAGE" \
  --build-arg SOURCE_DATE_EPOCH="$SOURCE_EPOCH" \
  --network none --no-cache \
  --provenance=false --sbom=false \
  --output "$out" .
