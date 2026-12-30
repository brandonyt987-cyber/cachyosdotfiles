#!/usr/bin/env bash
current=$(cat /sys/class/power_supply/BAT0/charge_control_end_threshold)

if [ "$current" -eq 80 ]; then
  # Desactivar límite (cargar al 100%)
  echo 100 | sudo -n tee /sys/class/power_supply/BAT0/charge_control_end_threshold
  notify-send "Batería" "Límite desactivado (Cargando al 100%)"
else
  # Activar límite (cargar al 80%)
  echo 80 | sudo -n tee /sys/class/power_supply/BAT0/charge_control_end_threshold
  notify-send "Batería" "Modo vida útil activado (Límite al 80%)"
fi
