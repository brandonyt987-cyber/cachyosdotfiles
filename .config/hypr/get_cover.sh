#!/bin/bash
FALLBACK=$(swww query | awk '{print $NF}')
url=$(playerctl metadata mpris:artUrl 2>/dev/null)

if [ -z "$url" ]; then
  cp "$FALLBACK" /tmp/hyprlock_cover.png
  exit 0
fi

if [[ "$url" == http* ]]; then
  curl -s "$url" -o /tmp/hyprlock_cover.png
else
  clean=$(echo "$url" | sed 's|file://||')
  cp "$clean" /tmp/hyprlock_cover.png
fi
