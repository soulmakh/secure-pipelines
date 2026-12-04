signed=false
for attempt in $(seq 1 24); do
  kubectl -n chains-lab get "$RUN" -o json > run.json
  signed=$(jq -r '.metadata.annotations[
    "chains.tekton.dev/signed"] // "false"' run.json)
  [ "$signed" = true ] && break
  sleep 5
done
[ "$signed" = true ] ||
  echo 'Not signed: inspect Chains before continuing' >&2
