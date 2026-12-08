#!/usr/bin/bash

trap cleanup EXIT
trap 'exit 130' INT
TMP=("$T1_DIR" "$T2_BASE" "$T3_FILE" "$T4_COL") # <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<< Associates all temporary variables to one global variable

stage_one() {
  echo "## DEBUG_STAGE_ONE ##"
  case $1 in
  img)
    DIR=/home/hibi/Pictures/
    ;;
  vid)
    DIR=/home/hibi/Videos/
    ;;
  esac
  T1_DIR=$(mktemp)  # <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<< Dump for Directory entries
  T2_BASE=$(mktemp) # <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<< Dump for Basename entries
  T3_FILE=$(mktemp)
  T4_COL=$(mktemp) # <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<< Dump for detected files in matched directory
  echo ">> DEBUG_TEMP_FILES : $TMP"
  find_dirbase $DIR
  fuz_column
  select_match
  check_line_num
  line_num_conditions "$1"
  check_files

  echo "## DEBUG_STAGE_ONE_END ##"
}
stage_two() {
  if [[ -n "$MATCH" ]]; then
    while [[ -n "$MATCH" ]]; do
      echo "## DEBUG_STAGE_TWO ##"
      STATE=$MATCH
      find_dirbase "$MATCH"
      fuz_column
      select_match
      check_line_num
      line_num_conditions "$1"
      check_files
      if [[ "$STATE" = "$MATCH" ]]; then
        echo ">> DEBUG_STATE : "$STATE" = "$MATCH""
        case $1 in
        img)
          launch_pqiv "$MATCH"
          exit
          ;;
        vid)
          launch_vlc "$MATCH"
          ;;
        esac
      fi
      echo "## DEBUG_STAGE_ONE_END ##"
    done
  fi
}
# Module
find_dirbase() {
  find "$1" -maxdepth 1 -type d -print >"$T1_DIR"
  echo ">> DEBUG_TEMP_DIR"
  cat "$T1_DIR"
  basename -a $(cat "$T1_DIR") >"$T2_BASE"
  echo ">> DEBUG_BASENAME"
  cat "$T2_BASE"
}
select_match() {
  AL="fuzzel --dmenu --hide-prompt --mesg="Picker" -w 12 -l "$COL""
  SEL=$(cat "$T2_BASE" | $AL)
  echo ">> DEBUG_SELECTION : $SEL"
  MATCH=$(grep --max-count 1 "$SEL" "$T1_DIR")
  echo ">> DEBUG_MATCHED : $MATCH"
  if ! [[ -n "$SEL" ]]; then
    exit 1
  fi
}
check_line_num() {
  echo ">> DEBUG_TEMP_DIR"
  cat "$T1_DIR"
  find "$MATCH" -maxdepth 1 -type d -print >"$T1_DIR"
  LINE_NUM=$(wc -l <"$T1_DIR")
  echo ">> DEBUG_LINE $LINE_NUM"
}
fuz_column() {
  cat "$T1_DIR" | wc -l >"$T4_COL"
  COL=$(cat "$T4_COL")
  echo ">> DEBUG_COLUMN_FILE $(cat $T4_COL)"
}
line_num_conditions() {
  if [[ $LINE_NUM -le 1 ]]; then
    if [[ "$1" = "img" ]]; then
      launch_pqiv "$MATCH"
      exit 0
    elif [[ "$1" = "vid" ]]; then
      launch_vlc "$MATCH"
      exit 0
    fi
  else
    return
  fi
}
check_files() {
  find "$MATCH" -maxdepth 4 -type f -print -quit >"$T3_FILE"
  echo ">> DEBUG_DETECTED_FILES : $(cat $T3_FILE)"
  FILE=$(cat "$T3_FILE")
  if ! [[ -n "$FILE" ]]; then
    echo ">> DEBUG_FILE : File was not detected"
    exit 1
  fi
}
find_matched_dir() {
  find "$MATCH" -maxdepth 1 -type d -print >"$T1_DIR"

  echo ">> DEBUG_MATCHED : $MATCH"
  echo ">> DEBUG_TEMP_DIR : "$(cat $T1_DIR)""
}
launch_pqiv() {
  find "$MATCH" -maxdepth 1 -type f -print -quit >"$T3_FILE"
  echo ">> DEBUG_DETECTED_FILES : $(cat $T3_FILE)"
  FILE=$(cat "$T3_FILE")
  if ! [[ -n "$FILE" ]]; then
    echo ">> DEBUG_FILE : File was not detected"
    exit 1
  else
    echo "!! Opening $1 !!"
    pqiv -c -i -n --watch-files=on --max-depth=1 --wait-for-images-to-appear --thumbnail-persistence=yes --watch-directories -T imageviewer --auto-montage-mode --thumbnail-size=256x256 "$1" >/dev/null 2>&1
  fi
}
launch_vlc() {
  echo "!! Opening $1 !!"
  vlc "$1" >/dev/null 2>&1
}
cleanup() {
  echo "!! Cleaning up !!"
  rm -f "$TMP"
  echo "!! Complete !!"
  exit
}
case "$1" in
img)
  stage_one img
  stage_two img
  ;;
vid)
  stage_one vid
  stage_two vid
  ;;
esac
