printf 'credential=LAB_SECRET_%s\n' \
  'ABCDEFGHIJKLMNOPQRSTUVWX' > config.env
git add config.env
git commit -m 'Add synthetic history canary'
printf '%s\n' 'credential=managed-at-runtime' \
  > config.env
git add config.env
git commit -m 'Remove canary from current files'
