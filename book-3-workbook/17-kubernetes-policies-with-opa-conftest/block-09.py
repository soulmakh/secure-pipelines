from copy import deepcopy
from hashlib import sha256
import json
from pathlib import Path


def encoded(value):
    return json.dumps(value, sort_keys=True).encode()


config = encoded({
    "architecture": "amd64",
    "os": "linux",
    "rootfs": {"type": "layers", "diff_ids": []},
})
config_digest = "sha256:" + sha256(config).hexdigest()
