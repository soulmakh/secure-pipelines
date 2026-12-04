import base64, json
from pathlib import Path

run = json.loads(Path("run.json").read_text())
uid = run["metadata"]["uid"]
key = "chains.tekton.dev/signature-taskrun-" + uid
value = run["metadata"]["annotations"][key]
Path("envelope.json").write_bytes(base64.b64decode(value))
results = {r["name"]: r["value"]
           for r in run["status"]["results"]}
content = base64.b64decode(results["content-base64"])
Path("message.txt").write_bytes(content)
