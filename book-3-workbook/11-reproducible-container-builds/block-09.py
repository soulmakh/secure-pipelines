import hashlib
import json
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
prefix = Path(sys.argv[2])
media = "application/vnd.oci.image."

def read_blob(desc):
    digest = desc["digest"]
    if not re.fullmatch(r"sha256:[a-f0-9]{64}", digest):
        raise ValueError("Unsupported digest")
    path = root / "blobs" / "sha256" / digest[7:]
    data = path.read_bytes()
    actual = "sha256:" + hashlib.sha256(data).hexdigest()
    if actual != digest:
        raise ValueError("Blob digest mismatch")
    if len(data) != desc["size"]:
        raise ValueError("Blob size mismatch")
    return data
