from pathlib import Path
import hashlib

wheels = list(Path("private-src/dist").glob("*.whl"))
assert len(wheels) == 1, "Expected one internal wheel"
digest = hashlib.sha256(wheels[0].read_bytes()).hexdigest()
line = f"velora-demo==1.0.0 --hash=sha256:{digest}\n"
Path("requirements.txt").write_text(line)
