#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "========================================="
echo "  Archangel Setup - Arch Linux / HyDE"
echo "========================================="
echo ""

# --- Package Installation ---

NATIVE_PKGS=(
    # Base System
    base base-devel linux linux-firmware amd-ucode grub efibootmgr sudo
    zram-generator smartmontools

    # Desktop Environment - Hyprland / HyDE
    hyprland hypridle hyprlock hyprpicker hyprsunset uwsm sddm
    xdg-desktop-portal-gtk xdg-desktop-portal-hyprland xdg-user-dirs xdg-utils
    polkit-gnome polkit-kde-agent kde-cli-tools

    # Status Bar & Menus
    waybar rofi wofi wlogout

    # Notifications
    dunst libnotify

    # Clipboard & Screenshots
    cliphist wl-clip-persist grim slurp satty

    # Terminal & Shell
    kitty zsh starship tmux

    # CLI Utilities
    bat btop htop cava duf eza fastfetch fd fzf jq parallel unzip wget
    imagemagick pacman-contrib

    # File Manager
    dolphin ark ffmpegthumbs udiskie

    # Editors
    vim neovim code

    # Browsers
    firefox firefox-developer-edition

    # Development
    git lazygit clang rust rust-analyzer nodejs npm typescript
    typescript-language-server pyright lua-language-server shellcheck
    bash-language-server tree-sitter-cli

    # Media
    vlc obs-studio wf-recorder playerctl
    pipewire pipewire-alsa pipewire-jack pipewire-pulse wireplumber
    libpulse pamixer pavucontrol gst-plugin-pipewire

    # Images
    loupe

    # Office & Documents
    libreoffice-fresh zathura zathura-pdf-mupdf okular

    # Fonts
    ttf-0xproto-nerd ttf-cascadia-code-nerd ttf-firacode-nerd ttf-hack-nerd
    ttf-iosevka-nerd ttf-jetbrains-mono-nerd ttf-meslo-nerd ttf-mononoki-nerd
    ttf-noto-nerd ttf-victor-mono-nerd noto-fonts noto-fonts-cjk noto-fonts-emoji

    # Gaming
    steam mangohud gamemode

    # Networking & Security
    networkmanager network-manager-applet iwd wireless_tools wpa_supplicant ufw

    # Theming
    kvantum kvantum-qt5 nwg-look nwg-displays qt5ct qt6ct
    qt5-graphicaleffects qt5-imageformats qt5-quickcontrols qt5-quickcontrols2
    qt5-wayland qt6-wayland

    # Display & Graphics
    vulkan-radeon xf86-video-amdgpu xf86-video-ati xorg-server xorg-xinit
    brightnessctl

    # Bluetooth
    blueman bluez bluez-utils

    # Misc
    flatpak nano
)

AUR_PKGS=(
    google-chrome
    spotify
    spicetify-cli
    swayosd-git
    ddcui
    wttrbar
    yay
)

echo "[1/5] Installing native packages..."
sudo pacman -S --needed --noconfirm "${NATIVE_PKGS[@]}"

echo ""
echo "[2/5] Installing AUR packages..."
if command -v yay &>/dev/null; then
    yay -S --needed --noconfirm "${AUR_PKGS[@]}"
else
    echo "  yay not found. Install yay first, then re-run this script."
    echo "  https://github.com/Jguer/yay"
fi

# --- Config Deployment ---

echo ""
echo "[3/5] Deploying configs..."

configs=(hypr kitty dunst fastfetch rofi waybar wlogout starship hyde)
for dir in "${configs[@]}"; do
    if [ -d "$SCRIPT_DIR/configs/$dir" ]; then
        mkdir -p "$HOME/.config/$dir"
        cp -r "$SCRIPT_DIR/configs/$dir/." "$HOME/.config/$dir/"
        echo "  -> $dir"
    fi
done

echo ""
echo "[4/5] Deploying shell configs..."
cp "$SCRIPT_DIR/shell/.zshrc" "$HOME/.zshrc"
echo "  -> .zshrc"
echo "  NOTE: .gitconfig not copied -- set up git manually:"
echo "    git config --global user.name \"Your Name\""
echo "    git config --global user.email \"your@email.com\""

# --- Zsh Plugins ---

echo ""
echo "[5/5] Installing zsh plugins..."
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
else
    echo "  -> zsh-autosuggestions already installed"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
else
    echo "  -> zsh-syntax-highlighting already installed"
fi

# --- Post-install ---

echo ""
echo "========================================="
echo "  Setup complete!"
echo "========================================="
echo ""
echo "Remaining manual steps:"
echo "  1. Generate SSH keys:  ssh-keygen -t ed25519 -C \"your@email.com\""
echo "  2. Configure git:      git config --global user.name \"Your Name\""
echo "  3. Enable firewall:    sudo ufw enable"
echo "  4. Reboot to apply all changes"
