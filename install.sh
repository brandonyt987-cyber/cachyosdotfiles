#!/bin/bash

# ============================================
#   Dotfiles Install Script
#   Repo: https://github.com/brandonyt987-cyber/cachyosdotfiles
#   For: CachyOS + Hyprland
# ============================================

set -e # stop on any error

REPO="https://github.com/brandonyt987-cyber/cachyosdotfiles.git"
DOTFILES_DIR="$HOME/dotfiles-temp"

echo ""
echo "╔══════════════════════════════════════╗"
echo "║     Installing Brandon's Dotfiles    ║"
echo "╚══════════════════════════════════════╝"
echo ""

# ── 1. Clone the repo ──────────────────────────────────────────
echo "📥 Cloning dotfiles repo..."
if [ -d "$DOTFILES_DIR" ]; then
  echo "  → Folder already exists, pulling latest..."
  git -C "$DOTFILES_DIR" pull
else
  git clone "$REPO" "$DOTFILES_DIR"
fi
echo "  ✓ Done"

# ── 2. Backup existing configs ─────────────────────────────────
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d_%H%M%S)"
echo ""
echo "💾 Backing up existing configs to $BACKUP_DIR ..."
mkdir -p "$BACKUP_DIR"

backup() {
  [ -e "$HOME/$1" ] && cp -r "$HOME/$1" "$BACKUP_DIR/" && echo "  → backed up $1"
}

backup .zshrc
backup .bashrc
backup .config/hypr
backup .config/waybar
backup .config/kitty
backup .config/fish
backup .config/zsh
backup .config/tmux
backup .config/rofi
backup .config/wezterm
backup .config/yazi
backup .config/swaync
backup .config/swayosd
backup .config/walker
backup .config/wlogout
backup .config/nvim
echo "  ✓ Done"

# ── 3. Copy dotfiles ───────────────────────────────────────────
echo ""
echo "📂 Copying dotfiles..."

copy_file() {
  src="$DOTFILES_DIR/$1"
  dst="$HOME/$1"
  if [ -e "$src" ]; then
    mkdir -p "$(dirname "$dst")"
    cp -r "$src" "$dst"
    echo "  ✓ $1"
  else
    echo "  ⚠ Skipped (not found): $1"
  fi
}

copy_file .zshrc
copy_file .bashrc
copy_file .config/hypr
copy_file .config/waybar
copy_file .config/kitty
copy_file .config/fish
copy_file .config/zsh
copy_file .config/tmux
copy_file .config/rofi
copy_file .config/wezterm
copy_file .config/yazi
copy_file .config/swaync
copy_file .config/swayosd
copy_file .config/walker
copy_file .config/wlogout
copy_file .config/nvim

# ── 4. Copy wallpapers & scripts ──────────────────────────────
echo ""
echo "🖼  Copying wallpapers and scripts..."

if [ -d "$DOTFILES_DIR/wallpapers" ]; then
  mkdir -p "$HOME/wallpapers"
  cp -r "$DOTFILES_DIR/wallpapers/." "$HOME/wallpapers/"
  echo "  ✓ wallpapers"
fi

if [ -d "$DOTFILES_DIR/scripts" ]; then
  mkdir -p "$HOME/scripts"
  cp -r "$DOTFILES_DIR/scripts/." "$HOME/scripts/"
  chmod +x "$HOME/scripts/"*.sh 2>/dev/null || true
  echo "  ✓ scripts (made executable)"
fi

# ── 5. Cleanup ─────────────────────────────────────────────────
echo ""
echo "🧹 Cleaning up temp folder..."
rm -rf "$DOTFILES_DIR"
echo "  ✓ Done"

# ── 6. Done ────────────────────────────────────────────────────
echo ""
echo "╔══════════════════════════════════════╗"
echo "║         ✅ Install Complete!         ║"
echo "╚══════════════════════════════════════╝"
echo ""
echo "  Backup saved to: $BACKUP_DIR"
echo "  Reload your shell:  source ~/.zshrc"
echo "  Then restart Hyprland or log out/in."
echo ""

