mkdir other-key
(cd other-key && cosign generate-key-pair)
check other-key/cosign.pub envelope.json message.txt
