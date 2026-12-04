export EXPECTED_REPO='OWNER/REPO'
export IMAGE='ghcr.io/owner/repo/provenance-lab'
read -r -p 'Approved source commit: ' EXPECTED_COMMIT
export EXPECTED_COMMIT
read -r -p 'Candidate sha256 digest: ' DIGEST
export DIGEST
export REF="$IMAGE@$DIGEST"
