tools/bin/python make_requirement.py
lab_pip install --require-hashes --no-cache-dir \
  --no-deps --only-binary=:all: --target result-hashed \
  --index-url http://127.0.0.1:8801/simple/ \
  -r requirements.txt
