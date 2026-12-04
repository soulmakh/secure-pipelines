#!/usr/bin/env bash
set -euo pipefail
printf 'Proposed tests\n'
if [[ ${LAB_VALUE:-} == 'public-lab-canary' ]]; then
  printf 'Proposed code can see the canary\n'
else
  printf 'Canary absent\n'
fi
