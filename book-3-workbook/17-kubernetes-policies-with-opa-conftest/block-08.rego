bounded(c) if {
    limits := c.resources.limits
    is_string(limits.cpu)
    is_string(limits.memory)
    regex.match(`^[1-9][0-9]*m$`, limits.cpu)
    regex.match(`^[1-9][0-9]*(Mi|Gi)$`, limits.memory)
}

deny contains msg if {
    some c in containers
    not bounded(c)
    msg := sprintf("Invalid or missing limits: %s",
        [c.name])
}
