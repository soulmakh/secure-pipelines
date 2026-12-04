cp message.txt changed.txt
printf '%s\n' 'extra line' >> changed.txt
check chains.pub envelope.json changed.txt
