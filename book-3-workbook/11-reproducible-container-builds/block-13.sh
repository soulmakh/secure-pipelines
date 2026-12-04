git add main.go .dockerignore .gitignore \
  Dockerfile Dockerfile.bad build-one.sh inspect-oci.py
git commit -m "Add container reproducibility experiment"
export SOURCE_COMMIT=$(git rev-parse HEAD)
export SOURCE_EPOCH=$(git log -1 --format=%ct)
mkdir -p build
printf '%s\n' "$SOURCE_COMMIT" > build/source-commit.txt
printf '%s\n' "$SOURCE_EPOCH" > build/source-epoch.txt
printf '%s\n' "$GO_IMAGE" > build/go-image.txt
printf '%s\n' "$BUILDKIT_IMAGE" > build/builder-image.txt
