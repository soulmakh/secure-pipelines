helm show values "$ARC_CHARTS/gha-runner-scale-set" \
  --version "$ARC_VERSION" > runner-defaults.yaml

helm install arc-lab \
  "$ARC_CHARTS/gha-runner-scale-set" \
  --version "$ARC_VERSION" \
  --kube-context kind-arc-lab \
  --namespace arc-runners \
  --values runner-values.yaml \
  --wait --timeout 5m
