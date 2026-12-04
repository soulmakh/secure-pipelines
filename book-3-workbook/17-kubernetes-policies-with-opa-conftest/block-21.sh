shopt -s nullglob
files=(k8s/*.json k8s/*.yaml k8s/*.yml)
if (( ${#files[@]} == 0 )); then
    echo 'No manifests to check' >&2
    exit 1
fi
conftest test --policy policy \
  --namespace main --fail-on-warn "${files[@]}"
