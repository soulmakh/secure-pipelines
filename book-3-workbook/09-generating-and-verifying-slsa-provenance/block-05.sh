export EXPECTED_COMMIT=$(git rev-parse HEAD)
printf '%s\n' "$EXPECTED_COMMIT"
gh workflow run provenance.yml --ref main
gh run list --workflow provenance.yml --limit 5
