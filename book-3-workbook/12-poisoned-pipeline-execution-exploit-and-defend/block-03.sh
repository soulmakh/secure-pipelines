cp trusted/pipeline.sh proposal/pipeline.sh
cat >> proposal/pipeline.sh <<'SCRIPT'
printf 'Instruction added to the definition\n'
SCRIPT
