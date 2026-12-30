#!/usr/bin/env bash
# Menú de Wi-Fi para Waybar (rofi + NetworkManager)

pkill -x rofi && exit 0 # segundo clic: cierra el menú

THEME="$HOME/.config/rofi/popup.rasi"
menu() { rofi -dmenu -i -no-custom -format i -theme "$THEME" "$@"; }
aviso() { notify-send -a "Wi-Fi" "Wi-Fi" "$1"; }

if [ "$(nmcli radio wifi)" != "enabled" ]; then
  op=$(printf '󰖩  Encender Wi-Fi\n' | menu -p "Wi-Fi")
  [ -n "$op" ] && nmcli radio wifi on
  exit 0
fi

conectar() { # $1 = SSID, $2 = seguridad
  local ssid="$1" sec="$2" pass conocida=""
  nmcli -t -e no -f NAME connection show | grep -Fxq -- "$ssid" && conocida=1

  if [[ "$sec" == *802.1X* && -z "$conocida" ]]; then
    aviso "«$ssid» es una red empresarial: configúrala en el editor"
    nm-connection-editor &
    return
  fi

  if [[ -n "$conocida" || -z "$sec" || "$sec" == "--" ]]; then
    aviso "Conectando a $ssid…"
    nmcli -w 25 device wifi connect "$ssid" >/dev/null 2>&1 && { aviso "Conectado a $ssid"; return; }
    [[ -z "$sec" || "$sec" == "--" ]] && { aviso "No se pudo conectar a $ssid"; return; }
  fi

  pass=$(rofi -dmenu -password -p "Contraseña" -mesg "$(sed 's/&/\&amp;/g; s/</\&lt;/g' <<<"$ssid")" -theme "$THEME" -theme-str 'mainbox { children: [ message, inputbar ]; }' </dev/null)
  [ -z "$pass" ] && return
  aviso "Conectando a $ssid…"
  if nmcli -w 25 device wifi connect "$ssid" password "$pass" >/dev/null 2>&1; then
    aviso "Conectado a $ssid"
  else
    # No dejar guardada una red nueva con la contraseña equivocada
    [ -z "$conocida" ] && nmcli connection delete id "$ssid" >/dev/null 2>&1
    aviso "No se pudo conectar a $ssid. Revisa la contraseña"
  fi
}

rescan=no
while true; do
  ssids=() secs=() filas=()
  declare -A vistas=()
  while IFS=: read -r uso senal sec ssid; do
    [[ -z "$ssid" || -n "${vistas[$ssid]}" ]] && continue
    vistas[$ssid]=1
    if ((senal >= 80)); then i="󰤨"; elif ((senal >= 60)); then i="󰤥"; elif ((senal >= 40)); then i="󰤢"; elif ((senal >= 20)); then i="󰤟"; else i="󰤯"; fi
    fila="$i  $ssid"
    [[ "$uso" == "*" ]] && fila+="  󰄬"
    ssids+=("$ssid") secs+=("$sec") filas+=("$fila")
  done < <(nmcli -t -e no -f IN-USE,SIGNAL,SECURITY,SSID device wifi list --rescan "$rescan" | LC_ALL=C sort -s -t: -k1,1r)

  # Si solo se ve la red actual, la lista guardada está vieja: buscar de verdad
  if [[ "$rescan" == no && ${#ssids[@]} -lt 2 ]]; then
    rescan=yes
    continue
  fi

  n=${#ssids[@]}
  sel=$(printf '%s\n' "${filas[@]}" "󰑐  Buscar de nuevo" "󰖪  Apagar Wi-Fi" | sed '/^$/d' | menu -p "Wi-Fi")
  [ -z "$sel" ] && exit 0
  if ((sel == n)); then rescan=yes; continue; fi
  if ((sel == n + 1)); then nmcli radio wifi off; exit 0; fi
  ((sel >= 0 && sel < n)) && conectar "${ssids[$sel]}" "${secs[$sel]}"
  exit 0
done
