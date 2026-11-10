#!/usr/bin/bash

case $1 in
loc)
  locate $2 &&
    sudo updatedb
  ;;
tldr)
  tldr $2
  tldr --update &
  disown
  ;;
esac
