import os
import urllib.error as errors
import urllib.request as http

env = os.environ
project = env['TARGET_PROJECT_ID']
if not project.isdigit():
    raise SystemExit('A numeric project ID is required')
expected = env['EXPECT_ACCESS']
if expected not in ('allow', 'deny'):
    raise SystemExit('Invalid EXPECT_ACCESS')
url = env['CI_API_V4_URL'] + '/projects/' + project
url += '/repository/files/proof.txt/raw?ref=main'
request = http.Request(url, headers={
    'JOB-TOKEN': env['CI_JOB_TOKEN'],
})
