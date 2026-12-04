: "${PYTHON_TAG:?Select a reviewed Python image tag}"
docker pull "python:$PYTHON_TAG"
docker image inspect "python:$PYTHON_TAG" \
  --format '{{index .RepoDigests 0}}'
