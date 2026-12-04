lab_pip install --no-cache-dir --no-deps \
  --only-binary=:all: --target result-mixed \
  --index-url http://127.0.0.1:8801/simple/ \
  --extra-index-url http://127.0.0.1:8802/simple/ \
  'velora-demo>=1,<3' --report mixed-report.json
