check() {
  cosign verify-blob-attestation --key "$1" \
    --signature "$2" --type slsaprovenance1 \
    --insecure-ignore-tlog "$3"
}
check chains.pub envelope.json message.txt
