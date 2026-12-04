import json
import os
from pathlib import Path

env = os.environ
issuer = env['ISSUER']
conditions = {
    issuer + ':aud': 'sts.amazonaws.com',
    issuer + ':sub': env['EXPECTED_SUB'],
}
trust = {
    'Version': '2012-10-17',
    'Statement': [{
        'Effect': 'Allow',
        'Principal': {'Federated': env['PROVIDER_ARN']},
        'Action': 'sts:AssumeRoleWithWebIdentity',
        'Condition': {'StringEquals': conditions},
    }],
}
Path('trust.json').write_text(json.dumps(trust, indent=2))
