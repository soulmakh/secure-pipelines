: "${CHECKOUT_TAG:?Choose a verified release tag}"
CHECKOUT_SHA=$(gh api \
  "repos/actions/checkout/commits/$CHECKOUT_TAG" \
  --jq '.sha')
printf '%s\n' "$CHECKOUT_SHA"
