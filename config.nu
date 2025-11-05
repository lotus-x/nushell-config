# config.nu
#
# Installed by:
# version = "0.108.0"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R

# alias
alias ll = ls -l
alias la = ls -a

def ua-drop-caches [] {
  sudo paccache -rk3
  yay -Sc --aur --noconfirm
}
alias ua-drop-caches = ua-drop-caches

def ua-update-all [] {
  let tempFile = (mktemp)
  sudo true
  rate-mirrors --save=($tempFile) arch --max-delay=21600
  sudo mv /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist-backup
  sudo mv ($tempFile) /etc/pacman.d/mirrorlist
  ua-drop-caches
  yay -Syyu --noconfirm
}
alias ua-update-all = ua-update-all

alias k = kubectl
alias t = terraform

alias lzg = lazygit
alias lzd = lazydocker


# theme
source ./nushell/themes/catppuccin_latte.nu

source ~/.zoxide.nu

source $"($nu.cache-dir)/carapace.nu"

source ~/.local/share/atuin/init.nu

# oh my posh
oh-my-posh init nu --config ~/nushell-config/oh-my-posh/catppuccin_latte.omp.json
# oh-my-posh init nu
