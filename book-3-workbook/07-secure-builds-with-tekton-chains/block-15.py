import base64, json
from pathlib import Path

envelope = json.loads(Path("envelope.json").read_text())
payload = base64.b64decode(envelope["payload"])
statement = json.loads(payload)
Path("statement.json").write_text(
    json.dumps(statement, indent=2) + "\n"
)
