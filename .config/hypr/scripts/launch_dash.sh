#!/bin/bash
sleep 1

kitty --class dash-btop --override font_size=9 -e btop &
sleep 0.4

kitty --class dash-matrix -e cmatrix -b &
sleep 0.4

kitty --class dash-clock -e tty-clock -c -C 4 &
sleep 0.4

kitty --class dash-cava -e cava &
sleep 0.4

kitty --class dash-bonsai -e cbonsai -li &
