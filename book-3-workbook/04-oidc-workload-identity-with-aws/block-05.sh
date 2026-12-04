aws iam create-open-id-connect-provider \
  --url "https://$ISSUER" \
  --client-id-list sts.amazonaws.com \
  --tags Key=Purpose,Value=oidc-lab
