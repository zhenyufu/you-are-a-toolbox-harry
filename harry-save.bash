#!/bin/bash
# Copy config from the system back into this repo.
set -euo pipefail

# Always resolve paths against the repo, not the caller's cwd.
cd "$(dirname "${BASH_SOURCE[0]}")"

# Note: plain `[ -f x ] && cp ...` is unsafe under `set -e` - a missing file
# makes the whole && list return non-zero and aborts the script.
save_file() {
    [ -f "$1" ] || return 0
    cp "$1" "$2"
    echo "saved $2"
}

save_file "$HOME/.vimrc"    dot_config/vimrc
save_file "$HOME/.tmux.conf" dot_config/tmux.conf
save_file "$HOME/.config/herdr/config.toml" dot_config/herdr/config.toml

# save platform-specific harry bash
case "$(uname -s)" in
    Linux*)  save_file "$HOME/.harry.bash" bash_script/harry-linux.bash ;;
    Darwin*) save_file "$HOME/.harry.bash" bash_script/harry-mac.bash ;;
    *) echo "unsupported platform: $(uname -s)" >&2; exit 1 ;;
esac

# nvim/lazyvim. rsync --delete so files removed upstream also disappear here;
# plain `cp -r` leaves orphans behind and the repo slowly drifts.
if [ -d "$HOME/.config/nvim" ]; then
    if command -v rsync >/dev/null 2>&1; then
        rsync -a --delete "$HOME/.config/nvim/" dot_config/nvim/
    else
        cp -r "$HOME/.config/nvim/." dot_config/nvim/
    fi
    echo "saved dot_config/nvim"
fi
