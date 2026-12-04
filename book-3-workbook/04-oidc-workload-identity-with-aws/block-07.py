permissions = {
    'Version': '2012-10-17',
    'Statement': [{
        'Effect': 'Allow',
        'Action': 'iam:GetRole',
        'Resource': env['ROLE_ARN'],
    }],
}
Path('permissions.json').write_text(
    json.dumps(permissions, indent=2)
)
