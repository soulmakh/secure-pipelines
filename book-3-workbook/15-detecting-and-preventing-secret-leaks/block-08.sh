gitleaks dir . \
  --config "$lab_dir/rules.toml" --redact=100
gitleaks git . --log-opts='--all' \
  --config "$lab_dir/rules.toml" --redact=100
