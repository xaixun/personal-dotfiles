# Uncomment this script to enable randomized fastfetch headers
# /home/hibi/Dotfiles/fastfetch/CONFIGGEN.sh
# Uncomoment this script to enable randomized fastfetch characters with no system info
# /home/hibi/Dotfiles/Scripts/chafa.sh
# Uncomoment this to enable figlet
figlet XAIXUN


IFS= read -r -d '' reminders <<'EOF'
#---------------------------#
|         REMINDERS         |
#---------------------------#

1) Continue developing the command center script in
   ~/Dotfiles/Scripts/menu/Main

   Try changing the [x] External menu to be a virtual
   entry too. The add function will add to the /src
   folder

2) Continue learning bash, QML, and rust.

3) Experiment with the read command, especially with
   detecting user input without needing to enter. I
   think this will be very good with a terminal 
   wallpaper picker or a selection menu!
EOF

printf '%s\n' $reminders


# Ensure XDG_RUNTIME_DIR exists and has the correct permissions
if [ -z "$XDG_RUNTIME_DIR" ]; then
    export XDG_RUNTIME_DIR=/run/user/$(id -u)
fi

# Fallback block if systemd failed to create it completely
if [ ! -d "$XDG_RUNTIME_DIR" ]; then
    export XDG_RUNTIME_DIR=/tmp/runtime-$(whoami)
    mkdir -p "$XDG_RUNTIME_DIR"
    chmod 700 "$XDG_RUNTIME_DIR"
fi

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
# export NVIM_APPNAME="lazyvim"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="fox"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change the frequency the auto-updater is run (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line to set how old an update must be before it's applied, manually or via the auto-updater (in days).
# zstyle ':omz:update' cooldown 10

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
export EDITOR=nvim # Uses nvim instead of vim for vi-mode plugin
 plugins=(git zsh-syntax-highlighting zsh-autosuggestions colored-man-pages vi-mode)

source $ZSH/oh-my-zsh.sh

VI_MODE_RESET_PROMPT_ON_MODE_CHANGE=true
VI_MODE_SET_CURSOR=true
PROMPT="$PROMPT\$(vi_mode_prompt_info)"
RPROMPT="\$(vi_mode_prompt_info)$RPROMPT"
# Vim-plugin Cursors
VI_MODE_CURSOR_NORMAL=2
VI_MODE_CURSOR_VISUAL=6
VI_MODE_CURSOR_INSERT=6
VI_MODE_CURSOR_OPPEND=0

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"


# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=3000
SAVEHIST=3000
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/hibi/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

# Personal envvars

export PATH=$PATH:/usr/local/go/bin
export PATH="$PATH:$(go env GOPATH)/bin"
export PATH="/home/hibi/.local/bin:$PATH"
export PATH=$PATH:/home/hibi/.cargo/bin
export PATH=$PATH:/usr/bin
export PATH=$PATH:/var/lib/flatpak/exports/bin
export PATH=$PATH:/home/hibi/APPS/bin
export PATH=$PATH:/home/hibi/APPS/go/bin
export PATH=$PATH:/usr/local/go
export GOROOT=/usr/lib/go
export HDATA=/home/DATA
export GOPATH=$HOME/APPS/go/
export GOPATH=$HOME/APPS/artcraft/
export PYTHONPATH=$HOME/.local/share/krita/python_packages:$PYTHONPATH
export XDG_RUNTIME_DIR=/run/user/$(id -u)
export XDG_MUSIC_DIR=/home/hibi/Music/

alias db="/home/hibi/Dotfiles/mango/scripts/db.sh"
alias s='sudo'
alias ls="ls --color=auto"
alias rm='rm -i'
alias rma='rm'
alias rmd='rm -irf'
alias rmad='rm -rf'
alias mkpdir='mkdir -p'
alias lsblk='lsblk -n'
alias cprr='cp -r'
alias pictures='cd /home/hibi/Pictures/'
alias videos='cd /home/hibi/Music/'
alias dots='cd /home/hibi/Dotfiles/'
alias docs='cd /home/hibi/Documents/'
alias downs='cd /home/hibi/Downloads/'
alias grep='grep --color=auto'
alias yt-dlp1='source /home/hibi/yt-dlp-venv/bin/activate'
alias 1='sudo pacman -Syu'
alias 1a='sudo pacman -Syu && yay -Syu && flatpak update'
alias 2='sudo pacman -S'
alias 2u='sudo pacman -U'
alias 3='sudo pacman -Rns'
alias 3dd='sudo pacman -Rdd'
alias y1='PATH="/usr/bin:$PATH" GOROOT="" yay -Syu'
alias y2='PATH="/usr/bin:$PATH" GOROOT="" yay -S'
alias y3='sudo rm -rf ~/.cache/yay && yay -Rns' 
alias n='nvim'
alias nz='nvim /home/hibi/Dotfiles/zshrc'
alias nmw='nvim /home/hibi/Dotfiles/mango/configurations'
alias mUSB1='sudo mount /dev/sda1 /USB'
alias uUSB1='sudo umount /dev/sda1'
alias p='sudo pacman'
alias qenq='sudo pacman -Qenq'
alias qenqG='sudo pacman -Qenq | grep'
alias qdtq='sudo pacman -Qdtq'
alias Yqdtq='yay -Qdtq'
alias Yqenq='yay -Qenq'
alias gc='git clone'
alias gp='git pull'
alias binsrch='ls /usr/bin | grep'
alias b='zen-browser & disown'
alias wallhaven='zen-browser wallhaven.cc'
alias facebook='zen-browser facebook.com'
alias youtube='zen-browser youtube.com'
alias print='system-config-printer'
alias xihaonayo!='poweroff'
alias nikinxiyo!='reboot'
alias dc='discord & disown'
alias music='sidra & disown'
alias loc='sudo updatedb && locate'
alias grow='cbonsai -S --time=0.05 -L 50'
alias steno='plover & disown'
alias svsc="sigye"
alias nk='nvim ~/.config/kitty/kitty.conf'
alias checktime='tty-clock -c -S -t -B -C 7'
alias tldrupdate="tldr --update"
alias obs="__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia obs"
alias dlplst="yt-dlp --extract-audio --audio-format mp3 --embed-metadata --embed-thumbnail --embed-info-json --audio-quality 0"
alias dlvid="yt-dlp --embed-metadata --embed-thumbnail --embed-info-json --audio-quality 0"
alias wm="wiremix"

source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme

# REMINDERS!!!

# Custom Functions
c() {
  cd -- $1 && ls
}

mc() {
  mv -- $1 $2 &&
    cd -- $2 &&
    ls
}
m() {
  mv -- $1 $2 &&
    ls --color=auto $2
}

victrl() {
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
}

git-push() {
  echo "Updating Github Repo"
  sleep 1 &&
  git add . &&
  git commit -m "new commit" &&
  git push -u origin main &&
  echo "done"
}

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh



# Go paths
[ -d ~/go ] && export GOPATH=$HOME/go
[ "$GOPATH" ] && [ -d "$GOPATH/bin" ] && PATH="$PATH:$GOPATH/bin"

if [ -d /opt/go/libexec ]
then
  export GOROOT=/opt/go/libexec
else
  if [ -d /opt/go ]
  then
    export GOROOT=/opt/go
  else
    [ -d /usr/local/go ] && export GOROOT=/usr/local/go
  fi
fi
[ -d ${GOROOT}/bin ] && {
  if [ $(echo $PATH | grep -c ${GOROOT}/bin) -ne "1" ]; then
    PATH="$PATH:${GOROOT}/bin"
  fi
}
[ -d $HOME/go/bin ] && {
  if [ $(echo $PATH | grep -c $HOME/go/bin) -ne "1" ]; then
    PATH="$PATH:$HOME/go/bin"
  fi
}
export PATH


