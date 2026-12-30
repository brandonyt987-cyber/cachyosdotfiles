# Dotfiles: CachyOS + Hyprland

Mi escritorio: Hyprland (configurado en Lua), Waybar, rofi, swaync, hyprlock y
wlogout, con colores generados por pywal a partir del fondo de pantalla.

## Instalación

Necesitas CachyOS (o Arch con los repositorios de CachyOS), `git`, `paru` y una
versión de Hyprland compatible con configuración en Lua (uso la 0.57).

```bash
git clone --recurse-submodules https://github.com/brandonyt987-cyber/cachyosdotfiles.git
cd cachyosdotfiles
bash install-apps.sh   # programas (revisa la lista antes: instala sin preguntar)
bash install.sh        # configuración
```

Después cierra sesión y entra en Hyprland. Pulsa `SUPER + F` para elegir fondo;
los fondos se leen de `~/Pictures/wallpapers`.

`install.sh` mueve tu configuración anterior a `~/.dotfiles-backup-FECHA`. Para
volver atrás, borra la nueva y mueve de vuelta esa copia.

## Ajusta esto a tu equipo

| Archivo | Qué cambiar |
|---|---|
| `~/.config/hypr/modules/monitors.lua` | Monitores (`hyprctl monitors` muestra los tuyos) |
| `~/.config/hypr/modules/input.lua` | Teclado: está en `latam` |
| `~/.config/hypr/modules/env.lua` | `LIBVA_DRIVER_NAME=iHD` es solo para Intel |
| `~/.config/hypr/modules/binds.lua` | Programas que abre cada atajo |

El botón de batería de Waybar alterna el límite de carga al 80 %. Solo funciona
en portátiles que lo permitan y con permiso de `sudo` sin contraseña para ese cambio.

## Atajos principales

| Atajo | Acción |
|---|---|
| `SUPER + Q` | Terminal (kitty) |
| `ALT + SPACE` | Lanzador de aplicaciones |
| `SUPER + E` | Archivos (Yazi) |
| `SUPER + G` | Navegador (Zen) |
| `SUPER + C` | Cerrar ventana |
| `SUPER + SHIFT + V` | Ventana flotante |
| `SUPER + V` | Portapapeles |
| `SUPER + F` | Cambiar fondo y colores |
| `SUPER + N` | Notificaciones |
| `SUPER + K` | Bloquear pantalla |
| `SUPER + L` | Menú de apagado |
| `SUPER + 1…0` | Cambiar de escritorio |
| `Print` | Captura de una zona |

## Qué incluye

`hypr`, `waybar`, `rofi`, `swaync`, `swayosd`, `wlogout`, `walker`, `wal`, `kitty`,
`foot`, `wezterm`, `fish`, `zsh`, `tmux`, `nvim`, `yazi`, `btop`, `cava`,
además de `scripts/` y `wallpapers/`.
