if expected == 'allow':
    if status != 200:
        raise SystemExit('Expected read failed')
    if body.strip() != b'lab-file':
        raise SystemExit('Unexpected file content')
else:
    if status not in (403, 404):
        raise SystemExit('Expected refusal not observed')
print('Check completed; HTTP status:', status)
