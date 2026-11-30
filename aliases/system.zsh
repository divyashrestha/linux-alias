# System and package management
# -----------------------------

# Defined once here so re-sourcing the loader can't duplicate them.
export EDITOR='code --wait'
export GIT_HOSTING='git@git.domain.com'
export QT_QPA_PLATFORM=xcb # Qt apps (e.g. Flameshot) need X11 under Wayland.

# asdf: source whichever integration exists (the old file sourced the bash one in zsh).
[[ -f "$HOME/.asdf/asdf.sh" ]] && source "$HOME/.asdf/asdf.sh"
[[ -f "$HOME/.asdf/completions/asdf.zsh" ]] && source "$HOME/.asdf/completions/asdf.zsh"

# The loader marks `path` as unique, so repeated sourcing won't duplicate entries.
path=("$HOME/.rbenv/bin" "$HOME/.composer/vendor/bin" "$HOME/.config/composer/vendor/bin" $path)

# apt
alias apt-update='sudo apt update'
alias apt-upgrade='sudo apt upgrade'
alias apt-uupgrade='apt-update && apt-upgrade'
alias apt-list-upgradable='apt list --upgradable 2>/dev/null'
alias apt-install-upgrade='sudo apt install --only-upgrade'

# Interactively upgrade packages one at a time.
upgrade_one_by_one() {
  print -- 'Running apt update...'
  apt-update
  print -- 'Completed apt update.'

  local option
  print -n 'Do you want to update all the packages? (y/N) '
  read -r option
  [[ "$option" != [yY] ]] && return

  print -- 'List of upgradable packages:'
  local -a packages
  packages=(${(f)"$(apt-list-upgradable | awk 'NR > 1 {print $1}')"})

  if (( ${#packages} == 0 )); then
    print -- 'No upgradable packages found.'
    return
  fi
  print -l -- "$packages"
  print -- 'Start updating one by one'

  local -a shuffled
  shuffled=($(printf '%s\n' "${packages[@]}" | shuf))

  local pkg ans
  for pkg in "${shuffled[@]}"; do
    print -- '--------------------------------------------------------------------'
    print -n "Update $pkg or exit? (y/n/e) "
    read -r ans
    case "$ans" in
      [Yy]) apt-install-upgrade "$pkg" ;;
      [Ee]) break ;;
    esac
  done
  print -- 'Completed updating one by one'
}
alias apt-update-packages='upgrade_one_by_one'

# Destructive system commands get distinct names and ask for confirmation.
sys-reboot() {
  local ans
  print -n 'Reboot the machine? [y/N] '
  read -r ans
  [[ "$ans" == [yY] ]] && sudo reboot
}
sys-shutdown() {
  local ans
  print -n 'Shut down the machine? [y/N] '
  read -r ans
  [[ "$ans" == [yY] ]] && sudo shutdown now
}

alias mcuo='sudo chown -R "$USER" .'
