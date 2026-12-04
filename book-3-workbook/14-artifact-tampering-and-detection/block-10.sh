test "$approved_digest" != "$changed_digest"
crane --insecure export "$image:release" - \
  | tar -xOf - artifact.txt
crane --insecure export \
  "$image@$approved_digest" - \
  | tar -xOf - artifact.txt
