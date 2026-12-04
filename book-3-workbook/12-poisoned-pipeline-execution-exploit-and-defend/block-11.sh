#!/usr/bin/env bash
set -euo pipefail
candidate=${1:?Candidate required}
case "$candidate" in
  approved-demo)
    printf 'Simulated publication allowed\n'
    ;;
  *)
    printf 'Candidate refused\n' >&2
    exit 1
    ;;
esac
