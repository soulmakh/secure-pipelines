export IMAGE='ghcr.io/your_account/sbom-lab'
read -r -p 'Approved Alpine digest reference: ' BASE_IMAGE
export BASE_IMAGE
[[ "$BASE_IMAGE" =~ @sha256:[a-f0-9]{64}$ ]] ||
  echo 'Not a digest reference: correct it first' >&2
