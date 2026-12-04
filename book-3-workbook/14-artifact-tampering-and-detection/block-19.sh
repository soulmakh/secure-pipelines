docker inspect "$registry_id" --format '{{.Name}}'
docker rm -f "$registry_id"
printf 'Lab directory: %s\n' "$lab_dir"
