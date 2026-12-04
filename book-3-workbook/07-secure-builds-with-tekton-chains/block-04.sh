kubectl -n tekton-chains get secret signing-secrets \
  -o jsonpath='{.data.cosign\.pub}' > public.b64
python3 - <<'PY'
import base64
from pathlib import Path
p = Path("public.b64")
public = base64.b64decode(p.read_bytes())
Path("chains.pub").write_bytes(public)
p.unlink()
PY
