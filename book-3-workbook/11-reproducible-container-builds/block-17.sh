cp -R build/good-a build/corrupt
python3 - <<'PY'
import json
from pathlib import Path
root = Path("build/corrupt")
index = json.loads((root / "index.json").read_text())
digest = index["manifests"][0]["digest"]
blob = root / "blobs" / "sha256" / digest[7:]
blob.chmod(0o644)
blob.write_bytes(blob.read_bytes() + b"changed")
PY
if python3 inspect-oci.py build/corrupt build/corrupt; then
  echo 'ERROR: damaged blob accepted' >&2
  exit 1
fi
