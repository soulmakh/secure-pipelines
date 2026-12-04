if bash verify.sh "$IMAGE:latest"; then
  echo 'ERROR: mutable tag accepted' >&2
  exit 1
fi
