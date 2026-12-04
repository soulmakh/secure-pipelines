helm install arc \
  "$ARC_CHARTS/gha-runner-scale-set-controller" \
  --version "$ARC_VERSION" \
  --kube-context kind-arc-lab \
  --namespace arc-systems \
  --wait --timeout 5m
