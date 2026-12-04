kubectl --context kind-arc-lab -n arc-runners get pods \
  -o custom-columns=NAME:.metadata.name,UID:.metadata.uid
