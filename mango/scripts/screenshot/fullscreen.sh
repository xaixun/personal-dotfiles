#!/usr/bin/bash
a="${1:-"1"}"
SCRDIR=/home/hibi/Pictures/Screenshots/$(date +%Y%m%d%H%M%S).png

case "$a" in
1)
  MONITOR=$(wlr-randr | grep -E '^[A-Za-z0-9_-]+' | awk '{ print $1 }' | fuzzel --dmenu) &&
    sleep .2
  grim -o $MONITOR $SCRDIR
  ;;
11)
  MONITOR=$(wlr-randr | grep -E '^[A-Za-z0-9_-]+' | awk '{ print $1 }' | fuzzel --dmenu) &&
    sleep .2
  grim -o $MONITOR - | wl-copy
  ;;
22)
  wayfreeze &
  sleep 0.2
  grim -g "$(slurp)" - | wl-copy
  killall wayfreeze
  ;;
2)
  wayfreeze &
  sleep 0.2
  grim -g "$(slurp)" $SCRDIR
  killall wayfreeze
  ;;
esac

# I GOT SCREENSHOT WORKING!!!!!!!!!!
