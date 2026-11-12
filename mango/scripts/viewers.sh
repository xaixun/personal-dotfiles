#!/usr/bin/bash

# Picture Directory explorer with pqiv facilitated by an app launcher.
# The current limitation of this script is the fact it can only display the full paths of each sub directory.
# So I will be experimenting with basename, and find -printf %f therein.

trap cleanup EXIT
trap 'exit 130' INT

# Function(s)
# Script stages
stage_one() {
  echo "## DEBUG_STAGE_ONE ##"
  AL="fuzzel --dmenu --hide-prompt"
  T=$(mktemp)
  T2=$(mktemp)
  T3=$(mktemp)
  SDIR=$(find /home/hibi/Pictures/ -maxdepth 1 -type d -print | $AL)
  echo ">> DEBUG_SDIR  $SDIR"
  FILE="$(find "$SDIR" -maxdepth 3 -type f -print -quit)"
  echo ">> DEBUG_FILE  $FILE"
  if [[ $SDIR = /home/hibi/Pictures/ ]]; then
    launch_pqiv
    exit 0
  fi
  check_dir
  find "$SDIR" -maxdepth 1 -type d -print >"$T"
  QNT="$(wc -l <$T)"
  echo ">> DEBUG_LINE  $QNT"
  echo ">> DEBUG_TMP1  $T"
  cat "$T"
  echo "## DEBUG_STAGE_ONE_END ##"
}
stage_two() {
  while [[ -n "$SDIR" ]]; do
    echo "## DEBUG_STAGE_TWO ##"
    TDIR="$SDIR" # <<<< For state comparison between the previous and current directory
    echo ">> DEBUG_TDIR  $TDIR"
    find "$SDIR" -maxdepth 1 -type d -print >"$T" #
    echo ">> DEBUG_SDIR  $SDIR"
    echo ">> DEBUG_TMP1  $(cat "$T")"
    check_qnt
    find_dir
    check_dir
    check_fileindir
    dec_dir
    if [[ "$SDIR" = "$TDIR" ]]; then
      break
    fi
    echo ">> DEBUG_STATE $SDIR = $TDIR"
    echo ">> DEBUG_FILE  $FILE"
    echo "## DEBUG_STAGE_TWO_END ##"
  done
}
stage_three() {
  echo "## DEBUG_STAGE_THREE ##"
  if [[ -n "$SDIR" ]]; then
    echo "$SDIR"
    find "$SDIR" -maxdepth 1 -type f -print -quit >"$T3"
    FILE=$(cat "$T3")
    if [[ -n "$FILE" ]]; then
      launch_pqiv
    else
      echo ">> Files do not exist in directory."
      exit 0
    fi
  else
    echo ">> Chosen Directory not defined."
    exit
  fi
  echo "## DEBUG_STAGE_THREE_END ##"
}

# Script Modules
launch_pqiv() {
  echo "!! Opening $SDIR !!"
  pqiv -c -i -n --watch-files=on --max-depth=1 --wait-for-images-to-appear --thumbnail-persistence=yes --watch-directories -T imageviewer --auto-montage-mode --thumbnail-size=256x256 "$SDIR" >/dev/null 2>&1
}
cleanup() {
  echo "!! Cleaning up !!"
  rm -rf "$T" "$T2" "$T3"
  echo "!! Reporting !!"
  q=$(find /tmp -maxdepth 1 -name 'tmp*' -type f -print -quit)
  if [[ -e "$q" ]]; then
    IFS= read -r -d '' f <<EOF || true
  $(ls --color=auto /tmp | grep tmp*)
EOF
    printf '%s\n' "$f"
  else
    echo "!! No temporary files found !!"
  fi
  echo "!! Complete !!"
  exit
}
dec_dir() {
  FILE=$(cat "$T2")
  SDIR=$(cat "$T" | $AL)
}
full_check() {
  find_dir
  check_dir
  check_fileindir
}
find_dir() {
  find "$SDIR" -maxdepth 1 -type d -print >"$T"
  find "$FILE" -maxdepth 3 -type f -print -quit >"$T2"
}
check_fileindir() {
  if [[ -d "$SDIR" ]]; then
    if ! [[ -n "$FILE" ]]; then
      echo "!! Files do not exist in directory. !!"
      exit 1
    fi
  fi
}
check_dir() {
  if ! [[ -n "$SDIR" ]]; then
    echo "!! Chosen Directory not defined. !!"
    exit 1
  fi
}
check_qnt() {
  QNT="$(wc -l <$T)"
  echo ">> DEBUG_LINE  $QNT"
  if [[ "$QNT" -eq 1 ]]; then
    if [[ -n "$FILE" ]]; then
      launch_pqiv
      exit 0
    else
      return
    fi
  fi
}

# Script Proper
stage_one
stage_two
stage_three
