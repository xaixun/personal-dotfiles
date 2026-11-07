#!/usr/bin/bash

case $1 in
1)
  a=$(ls /home/hibi/Pictures | fuzzel --dmenu)
  if [ -n "$a" ]; then
    b=/home/hibi/Pictures/$a
    echo "the directory is $b"
    echo "passing to sxiv"
    sxiv -b -t "$b"
  else
    echo "exiting"
    exit
  fi
  ;;
2)
  sxiv -b -t /home/hibi/Pictures/
  ;;
esac
