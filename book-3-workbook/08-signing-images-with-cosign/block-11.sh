bash verify.sh "$REF" > verified.json
jq . verified.json
