#!/bin/bash

# ============================================
#   App Install Script
#   For: CachyOS + Hyprland
# ============================================

set -e

echo ""
echo "╔══════════════════════════════════════╗"
echo "║       Installing Brandon's Apps      ║"
echo "╚══════════════════════════════════════╝"
echo ""

# ── Check paru is available ────────────────
if ! command -v paru &>/dev/null; then
  echo "❌ paru not found! Install it first:"
  echo "   sudo pacman -S --needed base-devel"
  echo "   git clone https://aur.archlinux.org/paru.git"
  echo "   cd paru && makepkg -si"
  exit 1
fi

# ── Apps to install ────────────────────────
APPS=(
  # Hyprland ecosystem
  hyprland
  waybar
  hyprpaper
  hypridle
  hyprlock
  xdg-desktop-portal-hyprland

  # Terminals
  kitty
  wezterm

  # Shell
  fish
  zsh
  starship

  # Notifications & OSD
  swaync
  swayosd

  # Launchers & menus
  rofi-wayland
  walker
  wlogout

  # File managers
  yazi
  dolphin

  # Editor
  neovim

  # Multiplexer
  tmux

  # Browser
  brave-bin

  # Music & media
  spotify-launcher

  # Communication
  discord

  # Office
  onlyoffice-bin

  # Fonts & theming
  ttf-jetbrains-mono-nerd
  noto-fonts-emoji

  # Utilities
  git
  curl
  wget
  unzip
  btop
  fastfetch
  pavucontrol
  brightnessctl
  playerctl
  grim
  slurp
  wl-clipboard
  polkit-kde-agent
)

echo "📦 Installing ${#APPS[@]} packages with paru..."
echo ""

paru -S --needed --noconfirm "${APPS[@]}"

echo ""
echo "╔══════════════════════════════════════╗"
echo "║         ✅ Apps Installed!           ║"
echo "╚══════════════════════════════════════╝"
echo ""
echo "  Next steps:"
echo "  1. Run the dotfiles install script"
echo "  2. Reboot or restart Hyprland"
echo ""
