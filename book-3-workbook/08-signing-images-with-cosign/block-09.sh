export EXPECTED_REPO='YOUR_ACCOUNT/YOUR_REPO'
export IMAGE='ghcr.io/your_account/your_repo/signature-lab'
read -r -p 'Expected sha256 digest: ' DIGEST
export DIGEST
[[ "$DIGEST" =~ ^sha256:[a-f0-9]{64}$ ]] ||
  echo 'Invalid digest: correct it before continuing' >&2
export REF="$IMAGE@$DIGEST"
