registry_id=$(docker run --pull=never -d \
  --name "$lab_name" \
  -p 127.0.0.1:5055:5000 \
  "$REGISTRY_IMAGE")
curl --fail http://127.0.0.1:5055/v2/
