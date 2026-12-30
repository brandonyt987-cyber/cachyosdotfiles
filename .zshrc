# Neutraliza p10k instant-prompt antes de que cachyos lo active
typeset -g POWERLEVEL9K_INSTANT_PROMPT=off

# Config base de CachyOS
source /usr/share/cachyos-zsh-config/cachyos-config.zsh

# Oh-my-posh toma el control del prompt (pisa a p10k)

eval "$(oh-my-posh init zsh --config ~/.config/zsh/my-prompt.omp.toml)"

export EDITOR="nvim"
unsetopt CORRECT

export XDG_DATA_DIRS=$XDG_DATA_DIRS:/var/lib/flatpak/exports/share:/home/$USER/.local/share/flatpak/exports/share

# Actualiza todo: repos + AUR + Flatpak. snap-pac crea los snapshots solo.
unalias update 2>/dev/null
update() {
  paru -Syu || return
  flatpak update
  local nuevos=$(pacdiff -o 2>/dev/null)
  [[ -n "$nuevos" ]] && print "\nConfiguraciones nuevas por revisar (.pacnew):\n$nuevos"
  if [[ ! -d /usr/lib/modules/$(uname -r) ]]; then print "\nSe actualizó el kernel: reinicia el equipo."; fi
}

unsetopt CORRECT

