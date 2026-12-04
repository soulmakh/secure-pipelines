package main

import rego.v1

container_shape(c) if {
    is_object(c)
    is_string(c.name)
    c.name != ""
    is_string(c.image)
    c.image != ""
}
