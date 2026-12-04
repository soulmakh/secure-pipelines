for v in a b; do
  jq -r '.packages[] |
    [.name, (.versionInfo // "")] | @tsv' \
    "release-$v.spdx.json" |
    LC_ALL=C sort -u > "release-$v.tsv"
done
diff -u release-a.tsv release-b.tsv
