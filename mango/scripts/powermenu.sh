#!/usr/bin/bash

trap cleanup EXIT
trap 'exit 130' INT

stage_one() {
  AL="fuzzel --dmenu --hide-prompt --mesg=powermenu -w 9 -l 3"
  SEL=$(echo -e "shutdown\nreboot\nexit" | $AL)
  echo ">> DEBUG_TEMP : $TMP"
  echo ">> DEBUG_SELECTION : $SEL"
}
stage_two() {
  case $SEL in
  shutdown)
    poweroff
    echo "!! SHUTDOWN !!"
    exit 0
    ;;
  reboot)
    reboot
    echo "!! REBOOT !!"
    exit 0
    ;;
  exit)
    pkill mango
    echo "!! EXIT !!"
    exit 0
    ;;
  esac
}

stage_one
stage_two
