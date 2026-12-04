if ! actual=$(crane --insecure digest \
  "$image:release"); then
  printf 'Cannot resolve release tag\n' >&2
  exit 2
fi
if [[ "$actual" != "$expected" ]]; then
  printf 'Unexpected artifact\n' >&2
  exit 1
fi
printf '%s@%s\n' "$image" "$actual"
