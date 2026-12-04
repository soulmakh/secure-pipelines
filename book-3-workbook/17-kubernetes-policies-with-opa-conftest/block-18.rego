test_init_image_denied if {
    result := deny with input as data.cases.bad_init
    "Image not allowed: prepare" in result
}
