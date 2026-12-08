#!/usr/bin/bash
a=$1
case $a in
loc)
  locate $2 &&
    sudo updatedb
  ;;
tldr)
  tldr $2
  tldr --update &
  disown
  ;;
zshvictrl)
  IFS= read -r -d '' text <<'EOF'
!! VIM ZSH PLUGIN CONTROLS !! 

Invariants

    [count]  : Quantity of something
    {motion} : Visual selection
    {char}   : Character, symbol
    Normal Mode: ESC, CTRL + [

Movement Keys (normal mode)

    $ : Move to the end of the line
    ^ : Move to the first non-black character of the line
    0 : Move to the first character of the line
    w : Move forward [count] of word(s) forward
    e : Move forward to the end of a word(s) [count]
    b : Move [count] word(s) backwards

Insertion Modes

    Insert Mode : i (before the cursor)
                  I (before the first character in the line)
    Append Mode : a (after the cursor)
                  A (at the end of the line)
    Insert Line : o (insert line below the current line)
                  O (insert line above the current line)
    Replace mode: R (Replace characters next to the cursor)

Deletion and Insert

    While in Insert Mode
    
        CTRL + H : Delete character before the cursor
        CTRL + W : Delete word before the cursor

    While in Normal Mode

        d{motion} : Delete text selected under {motion}
        dd        : Delete line
        D         : Delete characters under the cursor until the end of the line
        c{motion} : d{motion} then begin insert
        cc        : dd then begin insert
        C         : D then begin insert
        y{motion} : Copy selected under {motion} to clipboard
        P         : Paste clipboard content before the cursor
        p         : Paste clipboard content after the cursor
        r{char}   : Replace the character to the right of the cursor with {char}
        x[count]  : Delete [count] characters under and after the cursor
        X[count]  : Delete [count] characters before the cursor

  For more information, visit:
    https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/vi-mode
EOF
  printf '%s\n' "$text"
  ;;
esac
