#!/usr/bin/env bash
set -euo pipefail
builder=${1:?builder required}
recipe=${2:?Dockerfile required}
name=${3:?output name required}
: "${GO_IMAGE:?Go image required}"
: "${SOURCE_EPOCH:?source timestamp required}"
[[ "$name" =~ ^[a-z0-9-]+$ ]] ||
  { echo 'Invalid output name' >&2; exit 1; }
[[ "$SOURCE_EPOCH" =~ ^[0-9]+$ ]] ||
  { echo 'Invalid source timestamp' >&2; exit 1; }
mkdir -p build
[[ ! -e "build/$name" ]] ||
  { echo 'Output already exists' >&2; exit 1; }
out="type=oci,dest=build/$name,tar=false"
out+=",rewrite-timestamp=true"
out+=",compression=gzip,compression-level=6"
out+=",oci-mediatypes=true"
