layout = json.loads((root / "oci-layout").read_text())
if layout["imageLayoutVersion"] != "1.0.0":
    raise ValueError("Unsupported OCI layout")
index = json.loads((root / "index.json").read_text())
entries = index["manifests"]
while True:
    if len(entries) != 1:
        raise ValueError("Expected exactly one image")
    desc = entries[0]
    document = json.loads(read_blob(desc))
    if document["schemaVersion"] != 2:
        raise ValueError("Unsupported schema")
    if desc["mediaType"] == media + "index.v1+json":
        entries = document["manifests"]
        continue
    if desc["mediaType"] != media + "manifest.v1+json":
        raise ValueError("Expected OCI image manifest")
    manifest = document
    break
