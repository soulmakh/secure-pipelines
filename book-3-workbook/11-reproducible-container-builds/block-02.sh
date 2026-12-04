read -r -p 'Approved Go image: ' GO_IMAGE
read -r -p 'Approved BuildKit image: ' BUILDKIT_IMAGE
export GO_IMAGE BUILDKIT_IMAGE
sha='@sha256:[a-f0-9]{64}$'
[[ "$GO_IMAGE" =~ ^docker[.]io/library/golang$sha ]]
[[ "$BUILDKIT_IMAGE" =~ ^docker[.]io/moby/buildkit$sha ]]
