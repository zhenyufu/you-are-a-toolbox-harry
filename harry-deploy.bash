#!/bin/bash
# Copy config from this repo to the system. Safe to re-run.
set -euo pipefail

# Always resolve paths against the repo, not the caller's cwd.
cd "$(dirname "${BASH_SOURCE[0]}")"

case "$(uname -s)" in
    Linux*)  PLATFORM=linux;  SHELL_RC="$HOME/.bashrc" ;;
    Darwin*) PLATFORM=mac;    SHELL_RC="$HOME/.zshrc" ;;
    *) echo "unsupported platform: $(uname -s)" >&2; exit 1 ;;
esac

backup_and_copy() {
    local src="$1"
    local dst="$2"
    local label="$3"

    mkdir -p "$(dirname "$dst")"

    if [ -e "$dst" ]; then
        read -r -p "$label already exists at $dst. Overwrite? [y/N] " choice
        case "$choice" in
            y|Y)
                local backup
                backup="${dst}.bak.$(date +%Y%m%d%H%M%S)"
                mv "$dst" "$backup"
                echo "Backed up to $backup"
                cp -r "$src" "$dst"
                ;;
            *)
                echo "Skipping $label"
                ;;
        esac
    else
        cp -r "$src" "$dst"
    fi
}

echo "#### copying vimrc"
backup_and_copy dot_config/vimrc "$HOME/.vimrc" "vimrc"

echo "#### copying tmux.conf"
backup_and_copy dot_config/tmux.conf "$HOME/.tmux.conf" "tmux.conf"

echo "#### setting up nvim/lazyvim"
backup_and_copy dot_config/nvim "$HOME/.config/nvim" "nvim config"

echo "#### copying .harry.bash"
backup_and_copy "bash_script/harry-$PLATFORM.bash" "$HOME/.harry.bash" ".harry.bash"

echo "#### copying herdr config"
backup_and_copy dot_config/herdr/config.toml "$HOME/.config/herdr/config.toml" "herdr config"

echo "#### including .harry.bash in $SHELL_RC"
# Marker keeps this idempotent: re-running deploy must not stack duplicate blocks.
# Avoid sed -i here - GNU and BSD sed disagree on whether -i takes an argument.
if [ -e "$SHELL_RC" ] && grep -q '#### harry.bash' "$SHELL_RC"; then
    echo "already sourced, skipping"
else
    cat >> "$SHELL_RC" <<'EOF'

#### harry.bash
if [ -f "$HOME/.harry.bash" ]; then
    source "$HOME/.harry.bash"
fi
EOF
    echo "added source block"
fi
