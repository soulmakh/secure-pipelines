aws sts get-caller-identity
export AWS_REGION=eu-west-1
export AWS_PAGER=""
ACCOUNT_ID=$(aws sts get-caller-identity \
  --query Account --output text)
export ACCOUNT_ID
export ROLE_NAME=oidc-lab-github
export ISSUER=token.actions.githubusercontent.com
export ROLE_ARN="arn:aws:iam::$ACCOUNT_ID:role/$ROLE_NAME"
export PROVIDER_ARN="arn:aws:iam::$ACCOUNT_ID"
export PROVIDER_ARN="$PROVIDER_ARN:oidc-provider/$ISSUER"
