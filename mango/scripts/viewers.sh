#!/usr/bin/bash

case $1 in
1)
  SDIR=$(ls --directory /home/hibi/Pictures/*/ | fuzzel --dmenu)
  FILE=$(find $SDIR -type f -print -quit)
  if [[ -n $SDIR ]]; then
    if [[ -f $FILE ]]; then
      pqiv -c -i -n --watch-files=on --watch-directories --wait-for-images-to-appear --browse -T imageviewer --auto-montage-mode $SDIR
    fi
  else
    exit
  fi
  ;;
2)
  pqiv -c -i -n --watch-files=on --watch-directories --wait-for-images-to-appear --browse -T imageviewer --auto-montage-mode /home/hibi/Pictures/
  ;;
esac
