#!/bin/bash
WALLPAPER="$1"
awww img "$WALLPAPER" --transition-type wave --transition-step 30
wal -i "$WALLPAPER" -n
hyprctl reload
