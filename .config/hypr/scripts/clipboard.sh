#!/usr/bin/env bash
# Portapapeles estilo Windows: historial (cliphist) + elementos fijados.
# Enter: pegar · Alt+P: fijar/soltar · Supr: borrar · Alt+Supr: vaciar lo no fijado
PINS="${CLIP_PINS:-$HOME/.local/share/clipboard-pins}"
THUMBS="${XDG_CACHE_HOME:-$HOME/.cache}/clipboard-thumbs"
mkdir -p -m 700 "$PINS" "$THUMBS"

pkill -x rofi && exit 0

pegar() {
  sleep 0.15
  local clase mods=CTRL
  clase=$(hyprctl activewindow -j | jq -r '.class // empty')
  [ -z "$clase" ] && return
  [[ "$clase" =~ ^(kitty|foot|Alacritty|org\.wezfurlong\.wezterm) ]] && mods="CTRL SHIFT"
  hyprctl dispatch "hl.dsp.send_shortcut({ mods = \"$mods\", key = \"V\", window = \"activewindow\" })" >/dev/null
}

while true; do
  tipos=() refs=()
  lista=$(mktemp -p "${XDG_RUNTIME_DIR:-/tmp}")

  # 1. Fijados (el más reciente primero)
  while IFS= read -r f; do
    [ -f "$f" ] || continue
    tipos+=(pin) refs+=("$f")
    if [[ "$f" == *.img ]]; then
      printf '󰐃  Imagen\0icon\x1f%s\n' "$f"
    else
      printf '󰐃  %s\n' "$(head -c 300 "$f" | tr -d '\0' | tr -s '[:space:]' ' ' | cut -c1-90)"
    fi
  done < <(ls -1t "$PINS"/* 2>/dev/null) >"$lista"

  # 2. Historial. Miniaturas solo para las 15 imágenes más recientes
  imgs=0
  while IFS= read -r linea; do
    id=${linea%%$'\t'*} texto=${linea#*$'\t'}
    tipos+=(hist) refs+=("$linea")
    if [[ "$texto" == "[[ binary data "* ]]; then
      t="$THUMBS/$id.png"
      if [ ! -s "$t" ] && ((imgs < 15)); then
        cliphist decode <<<"$linea" | magick - -thumbnail 96x96 "png:$t" 2>/dev/null
      fi
      imgs=$((imgs + 1))
      printf 'Imagen %s\0icon\x1f%s\n' "$(sed -E 's/.* ([a-z]+ [0-9]+x[0-9]+) \]\]/\1/' <<<"$texto")" "$t"
    else
      printf '%s\n' "$texto"
    fi
  done < <(cliphist list | head -n 200) >>"$lista"

  if [ ${#tipos[@]} -eq 0 ]; then
    rm -f "$lista"; notify-send "Portapapeles" "Está vacío"; exit 0
  fi

  sel=$(rofi -dmenu -i -no-custom -format i -show-icons \
    -theme "$HOME/.config/rofi/clipboard.rasi" -mesg "Enter pegar · Alt+P fijar · Supr borrar · Alt+Supr vaciar" \
    -kb-remove-char-forward "" -kb-custom-1 "Alt+p" -kb-custom-2 "Delete" -kb-custom-3 "Alt+Delete" <"$lista")
  rc=$?
  rm -f "$lista"
  [[ -z "$sel" || "$sel" -lt 0 ]] && exit 0
  tipo=${tipos[$sel]} ref=${refs[$sel]}

  case $rc in
  0)
    if [ "$tipo" = pin ]; then
      if [[ "$ref" == *.img ]]; then wl-copy --type "$(file -b --mime-type "$ref")" <"$ref"; else wl-copy <"$ref"; fi
    else
      cliphist decode <<<"$ref" | wl-copy
    fi
    pegar
    exit 0
    ;;
  10)
    if [ "$tipo" = pin ]; then
      rm -f -- "$ref"
    else
      tmp=$(mktemp -p "$PINS" .nuevoXXXX)
      cliphist decode <<<"$ref" >"$tmp"
      ext=txt; [[ "$(file -b --mime-type "$tmp")" == image/* ]] && ext=img
      mv -f "$tmp" "$PINS/$(sha256sum "$tmp" | cut -c1-16).$ext"
    fi
    ;;
  11)
    if [ "$tipo" = pin ]; then rm -f -- "$ref"; else cliphist delete <<<"$ref"; rm -f "$THUMBS/${ref%%$'\t'*}.png"; fi
    ;;
  12)
    # Los fijados están en otra carpeta: cliphist wipe no los toca
    ok=$(printf 'Cancelar\nVaciar todo lo no fijado\n' | rofi -dmenu -no-custom -format i \
      -theme "$HOME/.config/rofi/clipboard.rasi" -mesg "¿Vaciar el historial? Los fijados se conservan")
    if [ "$ok" = 1 ]; then
      cliphist wipe
      rm -f -- "$THUMBS"/*.png
      wl-copy --clear
      notify-send "Portapapeles" "Historial vaciado. Los fijados siguen ahí"
      exit 0
    fi
    ;;
  *) exit 0 ;;
  esac
done
