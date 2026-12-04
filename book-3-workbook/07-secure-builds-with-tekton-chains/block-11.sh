RUN=$(kubectl create -f request.json -o name)
kubectl -n chains-lab wait "$RUN" \
  --for=condition=Succeeded --timeout=180s
kubectl -n chains-lab get "$RUN" -o json > run.json
