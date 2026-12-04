crane --insecure export \
  "$image@$approved_digest" - \
  | tar -xOf - artifact.txt
