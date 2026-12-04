deny contains "Input outside Deployment contract" if {
    not valid_input
}

containers contains c if {
    valid_input
    c := input.spec.template.spec.containers[_]
}

containers contains c if {
    valid_input
    p := input.spec.template.spec
    c := object.get(p, "initContainers", [])[_]
}
