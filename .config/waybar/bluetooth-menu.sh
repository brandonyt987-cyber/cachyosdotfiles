#!/usr/bin/env bash
# Menú de Bluetooth para Waybar (rofi + bluetoothctl)

pkill -x rofi && exit 0 # segundo clic: cierra el menú

menu() { rofi -dmenu -i -no-custom -format i -theme "$HOME/.config/rofi/popup.rasi" "$@"; }
aviso() { notify-send -a "Bluetooth" "Bluetooth" "$1"; }
bt() { timeout 25 bluetoothctl "$@" >/dev/null 2>&1; }
es() { bluetoothctl info "$1" | grep -q "$2: yes"; }

if ! bluetoothctl show | grep -q "Powered: yes"; then
  op=$(printf '󰂯  Encender Bluetooth\n' | menu)
  [ -n "$op" ] && { rfkill unblock bluetooth; bt power on || aviso "No se pudo encender"; }
  exit 0
fi

filtro=Paired
while true; do
  macs=() filas=()
  conectados=$(bluetoothctl devices Connected)
  while read -r _ mac nombre; do
    # Sin nombre real, bluetoothctl muestra la dirección: no aporta nada
    [[ -z "$mac" || "$nombre" == "${mac//:/-}" ]] && continue
    if grep -q "$mac" <<<"$conectados"; then fila="󰂱  $nombre  󰄬"; else fila="󰂯  $nombre"; fi
    macs+=("$mac") filas+=("$fila")
  done < <(if [ "$filtro" = Paired ]; then bluetoothctl devices Paired; else bluetoothctl devices; fi)

  n=${#macs[@]}
  sel=$(printf '%s\n' "${filas[@]}" "󰑐  Buscar dispositivos" "󰂲  Apagar Bluetooth" | sed '/^$/d' | menu)
  [ -z "$sel" ] && exit 0
  if ((sel == n)); then
    aviso "Buscando dispositivos…"
    bluetoothctl --timeout 8 scan on >/dev/null 2>&1
    filtro=todos
    continue
  fi
  if ((sel == n + 1)); then bt power off; exit 0; fi
  ((sel >= 0 && sel < n)) || exit 0

  mac=${macs[$sel]}
  nombre=$(bluetoothctl info "$mac" | sed -n 's/^\s*Alias: //p')
  if es "$mac" Connected; then
    bt disconnect "$mac"
    aviso "$nombre desconectado"
    exit 0
  fi
  aviso "Conectando a $nombre…"
  if ! es "$mac" Paired; then
    bt --agent NoInputNoOutput pair "$mac"
    es "$mac" Paired || { aviso "No se pudo emparejar $nombre. Prueba con clic derecho (bluetui)"; exit 1; }
    bt trust "$mac"
  fi
  bt connect "$mac"
  if es "$mac" Connected; then aviso "$nombre conectado"; else aviso "No se pudo conectar a $nombre"; fi
  exit 0
done
