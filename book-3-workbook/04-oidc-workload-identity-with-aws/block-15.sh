aws iam delete-role-policy --role-name "$ROLE_NAME" \
  --policy-name ReadOwnRole
aws iam delete-role --role-name "$ROLE_NAME"
