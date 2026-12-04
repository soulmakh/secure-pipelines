export EXPECTED_REPO='YOUR_ACCOUNT/YOUR_REPO'
export IMAGE='ghcr.io/your_account/your_repo/provenance-lab'
read -r -p 'Approved source commit: ' EXPECTED_COMMIT
export EXPECTED_COMMIT
read -r -p 'Candidate sha256 digest: ' DIGEST
export DIGEST
export REF="$IMAGE@$DIGEST"
