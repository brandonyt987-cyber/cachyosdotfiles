#!/bin/bash
WALL_DIR="/home/brandon/Pictures/wallpapers"
CHOICE=$(ls "$WALL_DIR" | rofi -dmenu -p "Wallpaper")

if [ -n "$CHOICE" ]; then
  SELECTED="$WALL_DIR/$CHOICE"
  ~/.config/hypr/scripts/cambiar_fondo.sh "$SELECTED"
  wal -i "$SELECTED" -n -q
  swaync-client -rs
  pkill -SIGUSR2 waybar
fi
