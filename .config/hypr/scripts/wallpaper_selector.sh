#!/bin/bash
WALL_DIR="/home/brandon/Pictures/wallpapers"
CHOICE=$(ls "$WALL_DIR" | rofi -dmenu -p "Wallpaper")
if [ -n "$CHOICE" ]; then
  ~/.config/hypr/scripts/cambiar_fondo.sh "$WALL_DIR/$CHOICE"
fi
