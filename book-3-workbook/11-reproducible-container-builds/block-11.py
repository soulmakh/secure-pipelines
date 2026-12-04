config = json.loads(read_blob(manifest["config"]))
if (config["os"], config["architecture"]) != (
    "linux", "amd64"
):
    raise ValueError("Unexpected platform")
for layer in manifest["layers"]:
    read_blob(layer)
