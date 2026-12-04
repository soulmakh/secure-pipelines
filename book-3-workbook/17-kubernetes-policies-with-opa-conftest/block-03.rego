valid_input if {
    is_object(input)
    input.apiVersion == "apps/v1"
    input.kind == "Deployment"
    p := input.spec.template.spec
    is_object(p)
    is_array(p.containers)
    count(p.containers) > 0
    every c in p.containers {
        container_shape(c)
    }
    initial := object.get(p, "initContainers", [])
    is_array(initial)
    every c in initial {
        container_shape(c)
    }
}
