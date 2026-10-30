#!/usr/bin/bash
a="${1:-""}"
SCRDIR=/home/hibi/Pictures/Screenshots/$(date +%Y%m%d%H%M%S).png

if [ "$a" == 1 ]; then
  MONITOR=$(wlr-randr | grep -E '^[A-Za-z0-9_-]+' | awk '{ print $1 }' | fuzzel --dmenu) &&
    sleep .2
  grim -o $MONITOR $SCRDIR
else
  MONITOR=$(wlr-randr | grep -E '^[A-Za-z0-9_-]+' | awk '{ print $1 }' | fuzzel --dmenu) &&
    sleep .2
  grim -o $MONITOR - | wl-copy
fi
