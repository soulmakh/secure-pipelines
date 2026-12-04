test "$approved_digest" != "$changed_digest" ||
  echo 'Digests are identical: stop here' >&2
crane --insecure export "$image:release" - \
  | tar -xOf - artifact.txt
crane --insecure export \
  "$image@$approved_digest" - \
  | tar -xOf - artifact.txt
