#!/usr/bin/bash

for x in /home/hibi/Dotfiles/fastfetch/assets/*; do
  symbols+=("$x")
done
for y in $(printf '%s\n' ${!symbols[@]}); do
  symnum+=("$y")
done
MAX=${symnum[-1]}
MIN=0
NUM=$((SRANDOM % (MAX - MIN + 1) + MIN))
chafa --align top,left --scale 0.6 "/home/hibi/Dotfiles/fastfetch/assets/$NUM.png"
