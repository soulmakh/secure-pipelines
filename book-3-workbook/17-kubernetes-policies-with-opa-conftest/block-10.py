media = "application/vnd.oci.image."
manifest = encoded({
    "schemaVersion": 2,
    "mediaType": media + "manifest.v1+json",
    "config": {
        "mediaType": media + "config.v1+json",
        "digest": config_digest,
        "size": len(config),
    },
    "layers": [],
})
Path("testdata/config.json").write_bytes(config)
Path("testdata/manifest.json").write_bytes(manifest)
image = (
    "registry.example.invalid/lab/demo@sha256:"
    + sha256(manifest).hexdigest()
)
