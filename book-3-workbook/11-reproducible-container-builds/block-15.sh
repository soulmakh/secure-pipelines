bash build-one.sh repro-a Dockerfile.bad bad-a
sleep 2
bash build-one.sh repro-b Dockerfile.bad bad-b
python3 inspect-oci.py build/bad-a build/bad-a
python3 inspect-oci.py build/bad-b build/bad-b
if cmp -s build/bad-a.digest build/bad-b.digest; then
  echo 'ERROR: expected a different manifest' >&2
  exit 1
fi
diff -u build/bad-a.layers.txt build/bad-b.layers.txt
