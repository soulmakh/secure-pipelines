deny contains msg if {
    valid_input
    p := input.spec.template.spec
    some field in {"hostNetwork", "hostPID", "hostIPC"}
    object.get(p, field, false) != false
    msg := sprintf("Host access forbidden: %s", [field])
}
