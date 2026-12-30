#!/bin/bash
# Instala los dotfiles (CachyOS / Arch + Hyprland).
# Lo que ya tengas se mueve a una copia de seguridad; no se borra nada.
set -euo pipefail

REPO="${REPO:-https://github.com/brandonyt987-cyber/cachyosdotfiles.git}"
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d_%H%M%S)"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
SRC="$TMP/dotfiles"

ITEMS=(
  .zshrc .bashrc .bash_profile
  .config/btop .config/cava .config/fish .config/foot .config/hypr
  .config/kitty .config/nvim .config/rofi .config/swaync .config/swayosd
  .config/tmux .config/wal .config/walker .config/waybar .config/wezterm
  .config/wlogout .config/yazi .config/zsh
)

command -v git >/dev/null || { echo "Falta git: sudo pacman -S git"; exit 1; }

echo "==> Descargando dotfiles (incluye los plugins de Yazi)"
git clone --depth 1 --recurse-submodules "$REPO" "$SRC"

# Los archivos sueltos no necesitan datos de git
find "$SRC/.config" -name .git -prune -exec rm -rf {} +
# Cambia la ruta personal del autor por la tuya
grep -rlIZ '/home/brandon' "$SRC/.config" | xargs -0 -r sed -i "s|/home/brandon|$HOME|g"

echo "==> Copia de seguridad en $BACKUP_DIR"
for item in "${ITEMS[@]}"; do
  [ -e "$SRC/$item" ] || continue
  if [ -e "$HOME/$item" ] || [ -L "$HOME/$item" ]; then
    mkdir -p "$BACKUP_DIR/$(dirname "$item")"
    mv "$HOME/$item" "$BACKUP_DIR/$item"
  fi
  mkdir -p "$(dirname "$HOME/$item")"
  cp -r "$SRC/$item" "$HOME/$item"
  echo "  ✓ $item"
done

echo "==> Fondos y scripts (sin sobrescribir los tuyos)"
mkdir -p "$HOME/Pictures/wallpapers" "$HOME/Pictures/Screenshots" "$HOME/scripts"
cp -r --update=none "$SRC/wallpapers/." "$HOME/Pictures/wallpapers/"
cp -r --update=none "$SRC/scripts/." "$HOME/scripts/"

# Waybar, rofi, kitty y hyprlock leen los colores que genera pywal
if command -v wal >/dev/null; then
  echo "==> Generando colores"
  wal -n -s -t -e -q -i "$HOME/Pictures/wallpapers/fondooo.jpg" || echo "  ! pywal falló; elige un fondo con SUPER+F"
else
  echo "  ! Falta pywal: ejecuta install-apps.sh y luego elige un fondo con SUPER+F"
fi

echo
echo "Listo. Cierra sesión y entra en Hyprland."
[ ! -d "$BACKUP_DIR" ] || echo "Tu configuración anterior: $BACKUP_DIR"
