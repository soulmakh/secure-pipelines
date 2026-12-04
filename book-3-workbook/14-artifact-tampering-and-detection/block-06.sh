docker buildx build --load \
  --provenance=false --sbom=false \
  -t "$image:approved" approved
docker push "$image:approved"
docker tag "$image:approved" "$image:release"
docker push "$image:release"
