#!/usr/bin/env bash
# Textos de música para hyprlock: titulo | artista | anterior | estado | siguiente
estado=$(playerctl status 2>/dev/null)
[[ "$estado" == Playing || "$estado" == Paused ]] || { echo; exit 0; }

campo() { # recorta y escapa para que hyprlock no lo tome como formato
  local t; t=$(playerctl metadata "$1" 2>/dev/null | head -n1)
  ((${#t} > 26)) && t="${t:0:25}…"
  sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g' <<<"$t"
}

case "$1" in
titulo) campo xesam:title ;;
artista) campo xesam:artist ;;
anterior) echo "󰒮" ;;
siguiente) echo "󰒭" ;;
estado) [ "$estado" = Playing ] && echo "󰏤" || echo "󰐊" ;;
esac
