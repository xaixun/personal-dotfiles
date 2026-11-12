#!/usr/bin/bash

AL="fuzzel --dmenu"
B=$(mktemp)
T=$(mktemp)
find /home/hibi/Pictures/ -maxdepth 1 -type d -print >$T
BDIR=$(find /home/hibi/Pictures/ -maxdepth 1 -type d -print)
SDIR=$(basename -a $(cat "$T") | $AL)
echo "TEMP $(cat $T)"
echo "SDIR $SDIR"
echo "BDIR $BDIR"
while [[ -n "$SDIR" ]]; do
  TDIR="$BDIR"
  grep -Fo "$SDIR" "$B" | $AL
done
#  FILE=$(find "$TDIR" -maxdepth 1 -type f -print -quit)
