#!/usr/bin/env bash

set -euo pipefail

log() { echo -e "\033[1;34m[•]\033[0m $1"; }

log "Configuring DNF..."
sudo tee /etc/dnf/dnf.conf >/dev/null <<CONF
[main]
gpgcheck=1
max_parallel_downloads=10
fastestmirror=True
defaultyes=True
installonly_limit=3
skip_if_unavailable=True
CONF

if ! rpm -q rpmfusion-free-release rpmfusion-nonfree-release >/dev/null; then
   log "Enabling RPM Fusion..."
   sudo dnf install -y \
      "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm" \
      "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm"
fi

if ! rpm -q terra-release >/dev/null; then
   log "Enabling Terra..."
   sudo dnf install -y --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release
fi

log "Installing packages..."
sudo dnf install -y \
   zsh zsh-autosuggestions zsh-syntax-highlighting oh-my-posh \
   kitty victormono-nerd-fonts neovim git curl wl-clipboard \
   htop lsd bat fd-find ripgrep fzf zoxide duf ncdu tree tmux \
   tldr lm_sensors fastfetch unar topgrade \
   firewalld dnf5-plugin-automatic

log "Installing codecs..."
sudo dnf install -y @multimedia --setopt=install_weak_deps=False --exclude=PackageKit-gstreamer-plugin
sudo dnf install -y ffmpeg --allowerasing

log "Enabling firewall and automatic updates..."
sudo tee /etc/dnf/automatic.conf >/dev/null <<CONF
[commands]
apply_updates = yes
CONF
sudo systemctl enable --now firewalld.service dnf5-automatic.timer

log "Installing apps..."
sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
sudo flatpak remote-modify --enable flathub
sudo flatpak install -y --noninteractive flathub \
   com.brave.Browser \
   org.signal.Signal \
   org.mozilla.thunderbird_esr \
   org.localsend.localsend_app \
   com.mattjakeman.ExtensionManager

if [ "$(getent passwd "$USER" | cut -d: -f7)" != /usr/bin/zsh ]; then
   log "Setting zsh as default shell..."
   sudo chsh -s /usr/bin/zsh "$USER"
fi
