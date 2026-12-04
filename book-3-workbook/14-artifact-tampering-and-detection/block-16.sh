docker tag "$image:approved" "$image:release"
docker push "$image:release"
bash check-release.sh "$image" \
  evidence/approved-digest.txt \
  > evidence/selected-image.txt
