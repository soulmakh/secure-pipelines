image_pattern := concat("", [
    `^registry\.example\.invalid/lab/`,
    `[a-z0-9][a-z0-9._/-]*@sha256:[a-f0-9]{64}$`,
])

deny contains msg if {
    some c in containers
    not regex.match(image_pattern, c.image)
    msg := sprintf("Image not allowed: %s", [c.name])
}
