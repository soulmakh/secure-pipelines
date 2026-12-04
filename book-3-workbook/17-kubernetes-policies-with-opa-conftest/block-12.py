good = {
    "apiVersion": "apps/v1",
    "kind": "Deployment",
    "metadata": {"name": "policy-lab"},
    "spec": {
        "replicas": 1,
        "selector": {"matchLabels": {"app": "lab"}},
        "template": {
            "metadata": {"labels": {"app": "lab"}},
            "spec": {"containers": [container]},
        },
    },
}
cases = {"good": good}


def new_case(name):
    cases[name] = deepcopy(good)
    return cases[name]["spec"]["template"]["spec"]
