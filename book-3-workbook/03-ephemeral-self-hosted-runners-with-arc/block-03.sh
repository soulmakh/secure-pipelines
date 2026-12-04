: "${APP_ID:?Set the GitHub App ID}"
: "${INSTALLATION_ID:?Set the installation ID}"
: "${APP_KEY_FILE:?Set the private key file path}"
INSTALL_KEY=github_app_installation_id

kubectl --context kind-arc-lab \
  -n arc-runners create secret generic arc-auth \
  --from-literal=github_app_id="$APP_ID" \
  --from-literal="$INSTALL_KEY=$INSTALLATION_ID" \
  --from-file=github_app_private_key="$APP_KEY_FILE"
