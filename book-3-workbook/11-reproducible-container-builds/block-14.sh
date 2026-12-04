for builder in repro-a repro-b; do
  docker buildx create \
    --name "$builder" --driver docker-container \
    --driver-opt "image=$BUILDKIT_IMAGE"
  docker buildx inspect "$builder" --bootstrap
done
