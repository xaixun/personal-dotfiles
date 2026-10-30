#!/usr/bin/bash

MIN=1
MAX=4
#NUM=$(shuf -i $MIN-$MAX -n 1)

RAND_NUM=$((SRANDOM % (MAX - MIN + 1) + MIN))
echo "DEBUG_NUM = $RAND_NUM"
echo "Linking config$RAND_NUM.jsonc"

ln -sf /home/hibi/Dotfiles/fastfetch/$RAND_NUM.jsonc /home/hibi/.config/fastfetch/config.jsonc

# if [ $RAND_NUM -gt 2 ]; then
#  ln -sf /home/hibi/Dotfiles/fastfetch/config2.jsonc /home/hibi/.config/fastfetch/config.jsonc
# else
#   ln -sf /home/hibi/Dotfiles/fastfetch/config.jsonc /home/hibi/.config/fastfetch/config.jsonc
# fi

fastfetch
