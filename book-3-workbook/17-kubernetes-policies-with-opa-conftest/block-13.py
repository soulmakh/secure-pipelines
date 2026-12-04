p = new_case("bad_tag")
p["containers"][0]["image"] = "demo:latest"
p = new_case("bad_context")
del p["containers"][0]["securityContext"][
    "allowPrivilegeEscalation"
]
p = new_case("bad_host")
p["hostPID"] = True
p = new_case("bad_limits")
del p["containers"][0]["resources"]["limits"]["memory"]
p = new_case("bad_empty")
p["containers"] = []
p = new_case("bad_init")
initial = deepcopy(container)
initial["name"] = "prepare"
initial["image"] = "demo:latest"
p["initContainers"] = [initial]
new_case("bad_kind")
cases["bad_kind"]["kind"] = "Service"
cases["bad_null"] = None
