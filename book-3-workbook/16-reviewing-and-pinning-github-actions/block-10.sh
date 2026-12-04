: "${ACTION_TAG:?Set the exact release tag to review}"
upstream=https://github.com/actions/checkout.git
git init audit/checkout
git -C audit/checkout remote add origin "$upstream"
git -C audit/checkout fetch --depth 1 origin \
  "refs/tags/$ACTION_TAG"
sha=$(git -C audit/checkout rev-parse \
  'FETCH_HEAD^{commit}')
printf '%s\n' "$sha" > reports/checkout-sha.txt
