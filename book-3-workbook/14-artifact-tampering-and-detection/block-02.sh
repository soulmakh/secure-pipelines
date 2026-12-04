lab_dir=$(mktemp -d)
cd "$lab_dir"
mkdir approved altered evidence
lab_name="artifact-lab-$(date +%s)-$$"
image="127.0.0.1:5055/$lab_name/demo"
printf 'Lab directory: %s\n' "$lab_dir"
