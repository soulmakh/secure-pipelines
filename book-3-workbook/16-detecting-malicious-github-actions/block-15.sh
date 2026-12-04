if bash scan-one.sh fixtures/interpolation.yml; then
  printf 'Unexpected acceptance\n'
else
  status=$?
  printf 'Refused with status %s\n' "$status"
fi
