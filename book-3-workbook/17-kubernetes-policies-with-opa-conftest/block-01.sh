opa version
conftest --version
python3 --version
lab_dir=$(mktemp -d -t velora-policy.XXXXXX)
cd "$lab_dir"
mkdir policy fixtures testdata k8s
