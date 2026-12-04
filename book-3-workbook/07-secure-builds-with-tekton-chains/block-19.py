import base64, json
from pathlib import Path

envelope = json.loads(Path("envelope.json").read_text())
payload = base64.b64decode(envelope["payload"])
statement = json.loads(payload)
statement["subject"][0]["name"] = "file:///other.txt"
changed = json.dumps(statement).encode()
envelope["payload"] = base64.b64encode(changed).decode()
Path("tampered.json").write_text(json.dumps(envelope))
