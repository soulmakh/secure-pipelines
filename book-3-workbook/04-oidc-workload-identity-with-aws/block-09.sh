: "${ACTION_TAG:?Select a verified action release}"
ACTION_REPO=aws-actions/configure-aws-credentials
ACTION_SHA=$(gh api \
  "repos/$ACTION_REPO/commits/$ACTION_TAG" --jq '.sha')
printf '%s\n' "$ACTION_SHA"
