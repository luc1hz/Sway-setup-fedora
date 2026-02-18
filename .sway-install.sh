#!/usr/bin/env bash
set -e

if [ "$EUID" -eq 0 ]; then
  echo "Do NOT run this as root."
  exit 1
fi

username="$(whoami)"

echo "==> Detecting distro..."

if command -v pacman &>/dev/null; then
    DISTRO="arch"
elif command -v dnf &>/dev/null; then
    DISTRO="fedora"
else
    echo "Unsupported distro"
    exit 1
fi

echo "==> Installing packages for $DISTRO..."

if [ "$DISTRO" = "arch" ]; then
    sudo pacman -S --needed --noconfirm \
        sway waybar foot fuzzel \
        brightnessctl pamixer pavucontrol \
        playerctl grim slurp swappy \
        mako wl-clipboard cliphist \
        autotiling nwg-drawer

elif [ "$DISTRO" = "fedora" ]; then
    sudo dnf install -y \
        sway waybar foot fuzzel \
        brightnessctl pamixer pavucontrol \
        playerctl grim slurp swappy \
        mako wl-clipboard cliphist \
        autotiling nwg-drawer \
        fontawesome-fonts google-noto-emoji-fonts
fi

echo "==> Deploying user configs..."

mkdir -p ~/.config
rsync -a config/ ~/.config/
rsync -a .local/ ~/.local/ 2>/dev/null || true

echo "==> Done."

