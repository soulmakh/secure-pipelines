package main

import rego.v1

test_good_allowed if {
    result := deny with input as data.cases.good
    count(result) == 0
}

test_all_bad_denied if {
    names := {
        "bad_tag", "bad_context", "bad_host",
        "bad_limits", "bad_empty", "bad_init",
        "bad_kind", "bad_null",
    }
    every name in names {
        result := deny with input as data.cases[name]
        count(result) > 0
    }
}
