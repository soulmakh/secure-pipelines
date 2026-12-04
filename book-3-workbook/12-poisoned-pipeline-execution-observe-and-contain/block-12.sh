bash trusted/publish.sh approved-demo
if bash trusted/publish.sh proposal-demo; then
  printf 'ERROR: unexpected approval\n' >&2
  exit 1
else
  printf 'Expected refusal observed\n'
fi
