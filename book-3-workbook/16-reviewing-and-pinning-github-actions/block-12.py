from pathlib import Path
import re

sha = Path("reports/checkout-sha.txt").read_text().strip()
if not re.fullmatch(r"[0-9a-f]{40}", sha):
    raise SystemExit("Invalid Git commit ID")
source = Path("fixtures/pinning.yml").read_text()
old = "actions/checkout@v6"
if source.count(old) != 1:
    raise SystemExit("Expected exactly one reference")
new = "actions/checkout@" + sha
Path("fixtures/pinned.yml").write_text(
    source.replace(old, new)
)
