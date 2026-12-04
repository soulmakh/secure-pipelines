kubectl -n tekton-pipelines rollout status \
  deployment/tekton-pipelines-controller --timeout=180s
kubectl -n tekton-pipelines rollout status \
  deployment/tekton-pipelines-webhook --timeout=180s
kubectl -n tekton-chains rollout status \
  deployment/tekton-chains-controller --timeout=180s
kubectl create namespace chains-lab
