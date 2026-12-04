bash build-one.sh repro-a Dockerfile good-a
bash build-one.sh repro-b Dockerfile good-b
python3 inspect-oci.py build/good-a build/good-a
python3 inspect-oci.py build/good-b build/good-b
cmp build/good-a.digest build/good-b.digest
cmp build/good-a.config.json build/good-b.config.json
cmp build/good-a.layers.txt build/good-b.layers.txt
