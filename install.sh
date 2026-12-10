#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install_packages() {
  echo "Installing Arch packages (Hyprland, Waybar, Wi-Fi, Audio, Zsh)..."
  sudo pacman -Syu --needed --noconfirm \
    linux-firmware \
    hyprland xdg-desktop-portal-hyprland xdg-desktop-portal-gtk hyprpolkitagent qt5-wayland qt6-wayland sddm \
    waybar swaync pavucontrol network-manager-applet blueman power-profiles-daemon ttf-jetbrains-mono-nerd \
    networkmanager bluez bluez-utils \
    pipewire pipewire-alsa pipewire-pulse pipewire-jack wireplumber gst-plugin-pipewire \
    zsh curl git kitty
}

enable_services() {
  echo "Enabling system services..."
  sudo systemctl enable --now NetworkManager
  sudo systemctl enable --now bluetooth
  sudo systemctl enable --now power-profiles-daemon
  sudo systemctl enable sddm
}

copy_configs() {
  echo "Copying Waybar and Hyprland configs..."
  mkdir -p "$HOME/.config/waybar" "$HOME/.config/hypr"
  cp -r "$SCRIPT_DIR/waybar/"* "$HOME/.config/waybar/"
  cp -r "$SCRIPT_DIR/hypr/"* "$HOME/.config/hypr/"
}

configure_zsh() {
  echo "Installing zsh..."
  sudo pacman -S --needed --noconfirm zsh curl git
  echo "Successfully installed zsh version: $(zsh --version)"
  chsh -s /usr/bin/zsh

  echo "Installing oh-my-zsh..."
  rm -rf ~/.oh-my-zsh
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
  git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
  echo "Adding oh-my-zsh plugins..."
  sed -i 's/\(^plugins=([^)]*\)/\1 zsh-autosuggestions zsh-syntax-highlighting/' ~/.zshrc

  echo "Installing powerlevel10k..."
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
  sed -i 's/ZSH_THEME="robbyrussell"/ZSH_THEME="powerlevel10k\/powerlevel10k"/g' ~/.zshrc
}

main() {
  install_packages
  enable_services
  copy_configs
  configure_zsh
  echo "Done! Reboot to start SDDM + Hyprland."
}

main "$@"
