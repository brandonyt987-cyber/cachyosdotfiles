#!/bin/bash
# Comprueba si ya se está ejecutando el inhibidor
if pgrep -f "sleep infinity" >/dev/null; then
  # Si ya existe, lo mata (vuelve el comportamiento normal)
  pkill -f "sleep infinity"
  notify-send "Caffeine" "Pantalla en modo normal (Suspensión activada)" -i display
else
  # Si no existe, lo activa en segundo plano
  systemd-inhibit --why="Caffeine activo" sleep infinity &
  notify-send "Caffeine" "Modo café activo (La pantalla NO se apagará)" -i display
fi
