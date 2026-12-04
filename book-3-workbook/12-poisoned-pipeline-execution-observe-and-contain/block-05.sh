#!/usr/bin/env bash
set -euo pipefail
source_dir=${1:?Source directory required}
bash "$source_dir/test.sh"
