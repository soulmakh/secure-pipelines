rules="$snapshot/.gitleaks.toml"
if [[ ! -f "$rules" ]]; then
  printf 'Detection configuration missing\n' >&2
  exit 1
fi
gitleaks dir "$snapshot" \
  --config "$rules" --redact=100 --exit-code 2
