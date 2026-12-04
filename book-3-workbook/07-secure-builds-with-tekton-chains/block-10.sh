kubectl apply -f task.yaml
python3 - <<'PY'
import json, os, re
from pathlib import Path
image = os.environ["BUSYBOX_IMAGE"]
assert re.fullmatch(r"[^\s@]+@sha256:[a-f0-9]{64}", image)
run = {
    "apiVersion": "tekton.dev/v1",
    "kind": "TaskRun",
    "metadata": {
        "generateName": "message-",
        "namespace": "chains-lab",
    },
    "spec": {
        "taskRef": {"name": "make-message"},
        "params": [{"name": "tool-image", "value": image}],
    },
}
Path("request.json").write_text(json.dumps(run))
PY
