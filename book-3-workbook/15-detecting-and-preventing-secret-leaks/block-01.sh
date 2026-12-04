git --version
gitleaks version
lab_dir=$(mktemp -d)
mkdir "$lab_dir/repo" "$lab_dir/reports"
cd "$lab_dir/repo"
git init -b main
git config user.name 'Security Lab'
git config user.email 'lab@example.invalid'
printf 'Lab directory: %s\n' "$lab_dir"
