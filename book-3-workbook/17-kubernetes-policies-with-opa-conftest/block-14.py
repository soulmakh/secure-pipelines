for name, value in cases.items():
    path = Path("fixtures") / f"{name}.json"
    path.write_text(json.dumps(value, indent=2) + "\n")
Path("testdata/cases.json").write_text(
    json.dumps({"cases": cases}, indent=2) + "\n"
)
Path("k8s/good.json").write_text(
    json.dumps(good, indent=2) + "\n"
)
