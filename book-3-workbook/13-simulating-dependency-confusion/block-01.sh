lab_dir=$(mktemp -d)
cd "$lab_dir"
printf 'Lab directory: %s\n' "$lab_dir"
python3 -m venv tools
