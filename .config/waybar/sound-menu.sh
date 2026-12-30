#!/usr/bin/env bash
# Panel de sonido: wiremix en el volumen general (el mismo que cambian las teclas)
pkill -f 'kitty --class kitty-audio' && exit 0 # segundo clic: cierra el panel

exec kitty --class kitty-audio -c ~/.cache/wal/colors-kitty.conf \
  -o font_family='JetBrainsMono Nerd Font' -o font_size=10 -o window_padding_width=10 \
  -o background_opacity=1 -o confirm_os_window_close=0 \
  wiremix --tab output --tabs output playback --max-volume-percent 100 --enforce-max-volume
