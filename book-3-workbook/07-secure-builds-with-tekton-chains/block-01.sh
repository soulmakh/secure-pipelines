kind create cluster --name chains-lab
kubectl --context kind-chains-lab apply \
  -f vendor/pipelines.yaml
kubectl --context kind-chains-lab apply \
  -f vendor/chains.yaml
kubectl config use-context kind-chains-lab
