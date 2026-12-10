# Arch Hyprland + Waybar + Zsh Setup

Clean Arch Linux post-install script that sets up:
- **Hyprland** + XDG desktop portals + `sddm`
- **Waybar** (Athena modular config) + `swaync`, `pavucontrol`, `nm-applet`, `blueman`, `power-profiles-daemon`, `ttf-jetbrains-mono-nerd`
- **Wi-Fi & Bluetooth** (`NetworkManager`, `bluez`)
- **Audio** (`pipewire`, `pipewire-pulse`, `wireplumber`)
- **Zsh** + Oh My Zsh + `zsh-autosuggestions` + `zsh-syntax-highlighting` + `powerlevel10k`

## Usage

```bash
git clone https://github.com/<your-username>/arch-hyprland-setup.git
cd arch-hyprland-setup
chmod +x install.sh
./install.sh
```

> **Note:** `hypr/` currently contains Omarchy Lua configs (`hyprland.lua`). On vanilla Arch without Omarchy, add a `hypr/hyprland.conf` before running `install.sh`.
