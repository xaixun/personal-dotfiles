#!/usr/bin/bash
# Random Number Generator
MAX=10
MIN=0
NUM=$((SRANDOM % (MAX - MIN + 1) + MIN))
# echo "DEBUG_NUM = $NUM"
source /home/hibi/Dotfiles/fastfetch/DATABASE.sh

# Initial Conditionals
if [ -f /home/hibi/Dotfiles/fastfetch/Template_TMP.jsonc ]; then
  rm /home/hibi/Dotfiles/fastfetch/Template_TMP.jsonc
  # echo "DEBUG : removed template"
fi
if [ -f /home/hibi/Dotfiles/fastfetch/Template.jsonc ]; then
  cp /home/hibi/Dotfiles/fastfetch/Template.jsonc /home/hibi/Dotfiles/fastfetch/Template_TMP.jsonc
  # echo "DEBUG : made template"
fi

# echo ${b[$NUM]}
# echo ${c[$NUM]}
# echo ${d[$NUM]}

# Text find and replace with Sed
sed -i "s|$x|$a|" /home/hibi/Dotfiles/fastfetch/Template_TMP.jsonc
sed -i "s/$y/${b[$NUM]}/" /home/hibi/Dotfiles/fastfetch/Template_TMP.jsonc
sed -i "s/$z/${c[$NUM]}/" /home/hibi/Dotfiles/fastfetch/Template_TMP.jsonc
sed -i "s/$v/${d[$NUM]}/" /home/hibi/Dotfiles/fastfetch/Template_TMP.jsonc
ln -sf /home/hibi/Dotfiles/fastfetch/Template_TMP.jsonc /home/hibi/.config/fastfetch/config.jsonc
fastfetch
