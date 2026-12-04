tools/bin/python - <<'PY'
from pathlib import Path
line = Path("requirements.txt").read_text().rstrip()
digit = "1" if line[-1] == "0" else "0"
Path("wrong-hash.txt").write_text(line[:-1] + digit + "\n")
PY
if lab_pip install --require-hashes --no-cache-dir \
  --no-deps --only-binary=:all: --target result-wrong \
  --index-url http://127.0.0.1:8801/simple/ \
  -r wrong-hash.txt; then
  echo 'ERROR: wrong hash accepted' >&2
fi
