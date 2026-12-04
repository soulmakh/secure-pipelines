: "${ARC_VERSION:?Select an ARC chart version}"
ARC_CHARTS=oci://ghcr.io/actions
ARC_CHARTS+=/actions-runner-controller-charts

helm show values \
  "$ARC_CHARTS/gha-runner-scale-set-controller" \
  --version "$ARC_VERSION" > controller-defaults.yaml
