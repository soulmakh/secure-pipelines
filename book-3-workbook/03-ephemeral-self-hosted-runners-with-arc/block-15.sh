helm uninstall arc-lab --namespace arc-runners \
  --kube-context kind-arc-lab
helm uninstall arc --namespace arc-systems \
  --kube-context kind-arc-lab
kind delete cluster --name arc-lab
