docker buildx build --load \
  --provenance=false --sbom=false \
  -t "$image:release" altered
docker push "$image:release"
changed_digest=$(crane --insecure digest \
  "$image:release")
printf '%s\n' "$changed_digest" \
  > evidence/changed-digest.txt
