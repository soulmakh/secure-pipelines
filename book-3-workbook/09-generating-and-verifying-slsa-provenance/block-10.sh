jq '{subject, predicateType,
  build: .predicate.buildDefinition,
  run: .predicate.runDetails}' statement.json
