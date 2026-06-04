#!/bin/bash
# ~/.config/waybar/hide-on-focus.sh
# Place this file and add to hyprland.conf:
#   exec-once = ~/.config/waybar/hide-on-focus.sh

SOCKET="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

socat -U - "UNIX-CONNECT:$SOCKET" | while read -r line; do
  case "$line" in
  activewindow\>*)
    pkill -SIGUSR1 waybar
    ;;
  focusedmon*)
    # no window focused (empty workspace)
    active=$(hyprctl activewindow -j | grep '"pid"' | grep -v '"-1"')
    if [ -z "$active" ]; then
      pkill -SIGUSR1 waybar
    fi
    ;;
  esac
done
