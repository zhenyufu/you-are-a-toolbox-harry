#!/bin/bash
# Sourced from ~/.bashrc via harry-deploy.bash. Keep it fast and quiet:
# anything that touches X must be guarded, or every ssh and tty shell spews errors.

## set editor
export VISUAL=nvim
export EDITOR=nvim
alias vi="nvim"

## set terminal color
# shellcheck disable=SC2034  # palette kept whole for reuse in custom prompts
{
red='\[\e[0;31m\]'
RED='\[\e[1;31m\]'
blue='\[\e[0;34m\]'
BLUE='\[\e[1;34m\]'
cyan='\[\e[0;36m\]'
CYAN='\[\e[1;36m\]'
green='\[\e[0;32m\]'
GREEN='\[\e[1;32m\]'
yellow='\[\e[0;33m\]'
YELLOW='\[\e[1;33m\]'
PURPLE='\[\e[1;35m\]'
purple='\[\e[0;35m\]'
nc='\[\e[0m\]'
}

if [ "$UID" = 0 ]; then
    PS1="$RED\\u$nc@$GREEN\\H$nc:\\$$nc "
else
    PS1="$BLUE\\u$nc@$GREEN\\H$nc:\\$$nc "
fi

## touchpad scrolling and super-to-ctrl remapping
# Lives in scripts/harry-xinput so the resume hook can re-apply it after
# suspend. Only runs when there is an X display to talk to.
if [ -n "${DISPLAY:-}" ] && command -v harry-xinput >/dev/null 2>&1; then
    harry-xinput
fi

## switch left ctrl and alt
# xmodmap -e "clear control"
# xmodmap -e "clear mod1"
# xmodmap -e "keycode 37 = Alt_L Meta_L"
# xmodmap -e "keycode 64 = Control_L"
# xmodmap -e "add control = Control_L Control_R"
# xmodmap -e "add mod1 = Alt_L Meta_L"

## to enable terminal ctrl copy paste: this needs a restart
## uncomment `~/.config/xfce4/terminal/accels.scm`:
# (gtk_accel_path "<Actions>/terminal-window/paste" "<Primary>v")
# (gtk_accel_path "<Actions>/terminal-window/copy" "<Primary>c")


#### Functions

## pass in a file and counts occurance of every word
harry-word-count() {
    tr -s '[:space:]' '\n' < "$1" | grep -v '^$' | sort | uniq -c | sort -bnr
}

## system info
harry-info() {
    echo '######## RAM'
    free
    echo '######## DISK'
    lsblk
}

## generate a desktop file for the executable, eg: harry-create-desktop-file name exec icon
harry-create-desktop-file() {
    if [[ $# -ne 3 ]]; then
        echo "pass in : name, executable path, icon path"
        return 1
    fi

    local desktop_file="$HOME/.local/share/applications/$1.desktop"
    echo "creating: $desktop_file"
    mkdir -p "$(dirname "$desktop_file")"

    # Single truncating write - appending would stack a second [Desktop Entry]
    # onto an existing file and produce something no launcher can parse.
    cat > "$desktop_file" <<EOF
[Desktop Entry]
Version=1.0
Name=$1
Exec=$2
Icon=$3
Terminal=false
Type=Application
EOF
}
