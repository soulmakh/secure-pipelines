lab_pip() {
  env -i PATH="$PATH" PIP_CONFIG_FILE=/dev/null \
    "$client_python" -m pip \
    --disable-pip-version-check "$@"
}
