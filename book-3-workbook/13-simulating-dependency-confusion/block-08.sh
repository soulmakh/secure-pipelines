tools/bin/python -m http.server 8801 \
  --bind 127.0.0.1 --directory indexes/private \
  > private-http.log 2>&1 &
private_pid=$!

tools/bin/python -m http.server 8802 \
  --bind 127.0.0.1 --directory indexes/public \
  > public-http.log 2>&1 &
public_pid=$!
