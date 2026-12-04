if gitleaks dir . \
  --config "$lab_dir/rules.toml" \
  --redact=100 --exit-code 2 \
  --report-format json \
  --report-path "$lab_dir/reports/files.json"; then
  scan_status=0
else
  scan_status=$?
fi
printf 'Scan status: %s\n' "$scan_status"
