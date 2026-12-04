cosign verify-blob-attestation \
  --key chains.pub \
  --signature envelope.json \
  --type slsaprovenance1 \
  --insecure-ignore-tlog \
  message.txt
