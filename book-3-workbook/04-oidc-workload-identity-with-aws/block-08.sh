: "${EXPECTED_SUB:?Export the observed main subject}"
python3 make-policies.py
python3 -m json.tool trust.json
python3 -m json.tool permissions.json
aws iam create-role --role-name "$ROLE_NAME" \
  --assume-role-policy-document file://trust.json \
  --max-session-duration 3600 \
  --tags Key=Purpose,Value=oidc-lab
aws iam put-role-policy --role-name "$ROLE_NAME" \
  --policy-name ReadOwnRole \
  --policy-document file://permissions.json
