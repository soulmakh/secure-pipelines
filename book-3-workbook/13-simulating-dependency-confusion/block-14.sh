lab_pip install --no-cache-dir --no-deps \
  --only-binary=:all: --target result-private \
  --index-url http://127.0.0.1:8801/simple/ \
  'velora-demo>=1,<3' --report private-report.json
