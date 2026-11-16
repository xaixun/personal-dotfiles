#!/usr/bin/bash

MAX=10
MIN=0
NUM=$((SRANDOM % (MAX - MIN + 1) + MIN))
/home/hibi/.cargo/bin/viu -a -w 15 -h 7 "/home/hibi/Dotfiles/fastfetch/assets/$NUM.png"
