#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# Fedora Post-Install Script
# Clones repo, installs packages, copies dotfiles
# ============================================================

REPO_URL="https://github.com/flyingPenguinW/OS-setup"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME="${HOME:-$HOME}"
DNF="sudo dnf -y"

# Ensure we are root for package operations
if [[ $EUID -ne 0 ]]; then
    echo "Re-running with sudo..."
    exec sudo "$0" "$@"
fi

echo "==> Installing git if missing..."
if ! command -v git &>/dev/null; then
    $DNF install git
fi

# ============================================================
# Enable COPR repos
# ============================================================
echo "==> Enabling copr lionheartp/Hyprland..."
if ! dnf copr list --enabled 2>/dev/null | grep -q lionheartp/Hyprland; then
    dnf copr enable lionheartp/Hyprland -y
fi

echo "==> Enabling copr aeiro/nwg-shell..."
if ! dnf copr list --enabled 2>/dev/null | grep -q aeiro/nwg-shell; then
    dnf copr enable aeiro/nwg-shell -y
fi

# ============================================================
# Enable Terra repo
# ============================================================
echo "==> Enabling Terra repo..."
if ! dnf repolist 2>/dev/null | grep -q '^terra'; then
    $DNF install --nogpgcheck \
        --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' \
        terra-release
fi

# ============================================================
# Update system
# ============================================================
echo "==> Updating system..."
$DNF upgrade --refresh

# ============================================================
# Install packages
# ============================================================
echo "==> Installing packages..."
$DNF install \
    neovim \
    tela-icon-theme \
    bibata-cursor-theme \
    noctalia-git \
    hyprland \
    grim \
    slurp \
    kitty \
    discord \
    mission-center \
    obs-studio \
    git \
    ripgrep \
    fsf \
    lsd \
    nwg-look \
    nwg-displays \
    spotify-player \
    starship \
    yazi \
    btop

# ============================================================
# Install Brave (origin flavor, not brave-beta)
# ============================================================
echo "==> Installing Brave Browser..."
curl -fsS https://dl.brave.com/install.sh | FLAVOR=origin sh

# ============================================================
# Install Zed editor
# ============================================================
echo "==> Installing Zed..."
curl -f https://zed.dev/install.sh | sh

# ============================================================
# Install zsh & plugins (optional but nice for Hyprland setup)
# ============================================================
# Uncomment if desired:
# $DNF install zsh zsh-autosuggestions zsh-syntax-highlighting

# ============================================================
# Copy dotfiles / configs
# ============================================================
echo "==> Copying dotfiles to ${HOME}..."

copy_config() {
    local src="$1" dst="$2"
    mkdir -p "$(dirname "$dst")"
    cp -rf "$src" "$dst"
    echo "  $dst"
}

# Shell
for f in .bash_profile .bashrc .nvidia-settings-rc; do
    [[ -e "$REPO_DIR/$f" ]] && cp -f "$REPO_DIR/$f" "$HOME/$f"
done

# ~/.config/*
config_src="$REPO_DIR/.config"
if [[ -d "$config_src" ]]; then
    mkdir -p "$HOME/.config"
    rsync -a --ignore-existing "$config_src/" "$HOME/.config/"
    # For existing dirs merge contents
    for dir in "$config_src"/*/; do
        dirname="$(basename "$dir")"
        if [[ -d "$HOME/.config/$dirname" ]]; then
            rsync -a "$dir" "$HOME/.config/$dirname"
        else
            cp -rf "$dir" "$HOME/.config/$dirname"
        fi
    done
    echo "  ~/.config/ (all subdirectories)"
fi

# Fonts
font_src="$REPO_DIR/.local/share/fonts"
if [[ -d "$font_src" ]]; then
    mkdir -p "$HOME/.local/share/fonts"
    cp -rf "$font_src"/* "$HOME/.local/share/fonts/"
    echo "  ~/.local/share/fonts/"
fi

# Noctalia state
state_src="$REPO_DIR/.local/state/noctalia"
if [[ -d "$state_src" ]]; then
    mkdir -p "$HOME/.local/state/noctalia"
    cp -rf "$state_src"/* "$HOME/.local/state/noctalia/"
    echo "  ~/.local/state/noctalia/"
fi

# GTK theme
themes_src="$REPO_DIR/.themes"
if [[ -d "$themes_src" ]]; then
    mkdir -p "$HOME/.themes"
    cp -rf "$themes_src"/* "$HOME/.themes/"
    echo "  ~/.themes/"
fi

# fzf
if [[ -d "$REPO_DIR/.fzf" ]]; then
    mkdir -p "$HOME/.fzf"
    cp -rf "$REPO_DIR/.fzf"/* "$HOME/.fzf/"
    echo "  ~/.fzf/"
fi

# ============================================================
# Refresh font cache
# ============================================================
echo "==> Refreshing font cache..."
fc-cache -fv

# ============================================================
# Enable graphical target & SDDM
# ============================================================
echo "==> Setting graphical.target as default..."
systemctl set-default graphical.target

echo "==> Enabling SDDM..."
systemctl enable sddm.service

echo ""
echo "==========================================="
echo "  Post-install complete!"
echo "  Reboot to start into SDDM + Hyprland."
echo "==========================================="
