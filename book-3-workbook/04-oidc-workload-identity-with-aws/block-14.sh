FILTER=AttributeKey=EventName
FILTER+=,AttributeValue=AssumeRoleWithWebIdentity
aws cloudtrail lookup-events \
  --region eu-west-1 --lookup-attributes "$FILTER" \
  --max-items 20 --output json > oidc-events.json
