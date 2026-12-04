try:
    with http.urlopen(request, timeout=20) as response:
        status = response.status
        body = response.read()
except errors.HTTPError as error:
    status = error.code
    body = b''
except errors.URLError:
    raise SystemExit('Network failure: inconclusive test')
