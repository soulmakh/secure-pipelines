lab_dir=$(mktemp -d)
printf 'Lab directory: %s\n' "$lab_dir"
cd "$lab_dir"
mkdir trusted proposal evidence
