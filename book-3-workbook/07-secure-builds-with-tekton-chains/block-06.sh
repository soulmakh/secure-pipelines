kubectl -n tekton-chains patch configmap chains-config \
  --type merge --patch-file chains-patch.yaml
kubectl -n tekton-chains rollout restart \
  deployment/tekton-chains-controller
kubectl -n tekton-chains rollout status \
  deployment/tekton-chains-controller --timeout=180s
