if bash check-policy.sh; then
    printf 'Accepted\n'
else
    status=$?
    printf 'Refused or incomplete: %s\n' "$status"
fi
