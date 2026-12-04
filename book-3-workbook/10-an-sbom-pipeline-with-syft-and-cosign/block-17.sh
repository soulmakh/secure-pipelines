#!/usr/bin/env bash
set -eu
status=0
grype sbom:received.spdx.json \
  --fail-on high -o json > vulnerabilities.json \
  || status=$?
case "$status" in
  0) echo 'No finding reached the selected threshold' ;;
  2) echo 'Threshold reached: promotion refused' ;;
  *) echo 'Scan incomplete or operational error' >&2 ;;
esac
printf '%s\n' "$status" > scan-exit-code.txt
exit "$status"
