hardened(c) if {
    s := c.securityContext
    s.runAsNonRoot == true
    is_number(s.runAsUser)
    s.runAsUser > 0
    s.allowPrivilegeEscalation == false
    s.readOnlyRootFilesystem == true
    object.get(s, "privileged", false) == false
    s.capabilities.drop == ["ALL"]
    object.get(s.capabilities, "add", []) == []
    s.seccompProfile.type == "RuntimeDefault"
}

deny contains msg if {
    some c in containers
    not hardened(c)
    msg := sprintf("Incomplete security context: %s",
        [c.name])
}
