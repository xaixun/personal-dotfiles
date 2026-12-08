#!/usr/bin/bash

a=$(ls /home/hibi/Pictures/Wallpapers/ | fuzzel --dmenu)
if [ -n $a ]; then
  b=/home/hibi/Pictures/Wallpapers/$a
  awww img "$b"
else
  exit
fi
