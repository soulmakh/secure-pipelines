def save(suffix, data):
    Path(str(prefix) + suffix).write_text(data)

save(".digest", desc["digest"] + "\n")
save(".manifest.json",
     json.dumps(manifest, indent=2, sort_keys=True))
save(".config.json",
     json.dumps(config, indent=2, sort_keys=True))
save(".layers.txt", "\n".join(
    layer["digest"] for layer in manifest["layers"]
) + "\n")
print(desc["digest"])
