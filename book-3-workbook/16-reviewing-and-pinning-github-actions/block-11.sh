git -C audit/checkout show "$sha:action.yml"
git -C audit/checkout ls-tree -r --name-only "$sha"
