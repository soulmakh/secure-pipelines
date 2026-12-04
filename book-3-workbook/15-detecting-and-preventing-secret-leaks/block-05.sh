printf '%s\n' \
  'credential=LAB_SECRET_TOO_SHORT' > config.env
gitleaks dir . \
  --config "$lab_dir/rules.toml" \
  --redact=100 --exit-code 1
