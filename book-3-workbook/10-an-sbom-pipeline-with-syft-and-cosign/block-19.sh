jq '[.matches[].vulnerability.severity] |
  group_by(.) | map({severity: .[0], count: length})' \
  vulnerabilities.json
