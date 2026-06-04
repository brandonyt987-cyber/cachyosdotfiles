#!/usr/bin/env bash
IMAGE="$1"
if [[ -z "$IMAGE" ]]; then
  echo "Usage: sync_colors.sh <image>"
  exit 1
fi
if [[ -d "$IMAGE" ]]; then
  IMAGE=$(find "$IMAGE" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.webp" \) | shuf -n 1)
fi
awww img "$IMAGE" --transition-type grow --transition-pos 0.5,0.5 --transition-duration 1.5 --transition-fps 60
wal -i "$IMAGE" -n --saturate 0.6
hyprctl reload 2>/dev/null || true
pkill -SIGUSR2 waybar 2>/dev/null || true
pkill -SIGUSR2 dunst 2>/dev/null || true
echo "Colors synced from $(basename "$IMAGE")"
