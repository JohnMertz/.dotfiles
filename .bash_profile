# vim: ft=sh

# If running bash (vs. login prompt)
if [ -n "$BASH_VERSION" ]; then
  # include .bashrc if it exists
  if [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
  fi
elif [ -z "$DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
  exec sway -c $USER/.config/sway/config &>$USER/.local/state/sway.log
fi

if [ -f $HOME/.dotfiles/bash/env_exports ]; then
  source $HOME/.dotfiles/bash/env_exports
fi

source "$HOME/.dotfiles/bash/path"
if [ -f "/run/.containerenv" ]; then
  source "$HOME/.dotfiles/bash/bash_profile.distrobox"
else
  source "$HOME/.dotfiles/bash/bash_profile.host"
fi
