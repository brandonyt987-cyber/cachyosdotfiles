# Neutraliza p10k instant-prompt antes de que cachyos lo active
typeset -g POWERLEVEL9K_INSTANT_PROMPT=off

# Config base de CachyOS
source /usr/share/cachyos-zsh-config/cachyos-config.zsh

# Oh-my-posh toma el control del prompt (pisa a p10k)

eval "$(oh-my-posh init zsh --config ~/.config/zsh/my-prompt.omp.toml)"

export EDITOR="nvim"
unsetopt CORRECT

export XDG_DATA_DIRS=$XDG_DATA_DIRS:/var/lib/flatpak/exports/share:/home/$USER/.local/share/flatpak/exports/share

# Update alias
alias update='sudo snapper cleanup timeline && sudo pacman -Syu'

unsetopt CORRECT
