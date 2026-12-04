actionlint fixtures/corrected.yml
zizmor --offline --no-ignores fixtures/corrected.yml
PR_TITLE='text; marker=$(not_executed)'
printf '%s\n' "$PR_TITLE"
