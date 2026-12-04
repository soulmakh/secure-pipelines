printf 'credential=LAB_SECRET_%s\n' \
  'ABCDEFGHIJKLMNOPQRSTUVWX' > config.env
git add config.env
printf '%s\n' 'credential=managed-at-runtime' \
  > config.env
git commit -m 'Test staged canary'
