#!/usr/bin/bash
a="${1:-"1"}"
SCRDIR=/home/hibi/Pictures/Screenshots/$(date +%Y%m%d%H%M%S).png
AL="fuzzel --dmenu --hide-prompt --mesg=monitor -w 7 -l 3"

case "$a" in
1)
  MONITOR=$(wlr-randr | grep -E '^[A-Za-z0-9_-]+' | awk '{ print $1 }' | $AL) &&
    sleep .4
  grim -o $MONITOR $SCRDIR
  ;;
11)
  MONITOR=$(wlr-randr | grep -E '^[A-Za-z0-9_-]+' | awk '{ print $1 }' | $AL) &&
    sleep .4
  grim -o $MONITOR - | wl-copy
  ;;
111)
  MONITOR=$(wlr-randr | grep -E '^[A-Za-z0-9_-]+' | awk '{ print $1 }' | $AL) &&
    sleep .4
  grim -o $MONITOR - | satty --filename -
  ;;
22)
  wayfreeze &
  sleep 0.4
  grim -g "$(slurp)" - | wl-copy
  killall wayfreeze
  ;;
2)
  wayfreeze &
  sleep 0.4
  grim -g "$(slurp)" $SCRDIR
  killall wayfreeze
  ;;
222)
  wayfreeze & # the ampersand ( & ) basically launches the program as background. Meaning the script will continue after launching the program.
  PID=$!      # $! basically grabs the process ID of the first background program launched
  sleep .4
  SEL=$(slurp 2>/dev/null) # The variable basically captures the coordinates of slurp while wayfreeze is active.
  kill "$PID" 2>/dev/null  # Kills $! ( wayfreeze )
  if [[ -z "$SEL" ]]; then # [[ -z ]] basically checks if the string inside of something is empty.
    exit 0
  fi
  TMP="/tmp/screenshot.png" # Creates a temporary dump of the data to be made by grim.
  grim -g "$SEL" "$TMP"
  satty --filename "$TMP" --early-exit # --early-exit basically makes satty quicker to terminate.
  rm -f "$TMP"
  ;;
esac

# I GOT SCREENSHOT WORKING!!!!!!!!!!
