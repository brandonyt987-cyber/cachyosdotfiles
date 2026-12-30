#!/bin/bash
# Prepara la carátula para hyprlock. Si algo falla, usa el fondo actual.
OUT=/tmp/hyprlock_cover.png
ULTIMA=/tmp/hyprlock_cover.url
url=$(playerctl metadata mpris:artUrl 2>/dev/null)

# Misma canción: no volver a descargar
[[ -n "$url" && -s "$OUT" && "$url" == "$(cat "$ULTIMA" 2>/dev/null)" ]] && exit 0

case "$url" in
http*) curl -sf --max-time 3 "$url" -o "$OUT" && { echo "$url" >"$ULTIMA"; exit 0; } ;;
file://*) cp "${url#file://}" "$OUT" 2>/dev/null && { echo "$url" >"$ULTIMA"; exit 0; } ;;
esac

rm -f "$ULTIMA"
FALLBACK=$(awww query | sed -n 's/.*image: //p' | head -n1)
[ -f "$FALLBACK" ] && cp "$FALLBACK" "$OUT"
exit 0
