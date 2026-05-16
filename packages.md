# Archangel Packages

All explicitly installed packages on this system.
Install any section with:

```bash
# For native packages (pacman)
pacman -S --needed $(grep -v '^#' section.txt | grep -v '^$' | tr '\n' ' ')

# For AUR packages (yay)
yay -S --needed $(grep -v '^#' section.txt | grep -v '^$' | tr '\n' ' ')
```

Or run `install.sh` to install everything at once.

---

## Base System

base
base-devel
linux
linux-firmware
amd-ucode
grub
efibootmgr
sudo

## Boot & Storage

zram-generator
smartmontools

## Desktop Environment - Hyprland / HyDE

hyprland
hypridle
hyprlock
hyprpicker
hyprsunset
uwsm
sddm
xdg-desktop-portal-gtk
xdg-desktop-portal-hyprland
xdg-user-dirs
xdg-utils
polkit-gnome
polkit-kde-agent
kde-cli-tools

## Status Bar & Menus

waybar
rofi
wofi
wlogout

## Notifications & OSD

dunst
libnotify
swayosd-git

## Clipboard & Screenshots

cliphist
wl-clip-persist
grim
slurp
satty

## Terminal & Shell

kitty
zsh
starship
tmux

## CLI Utilities

bat
btop
htop
cava
duf
eza
fastfetch
fd
fzf
jq
parallel
ripgrep-all
unzip
wget
imagemagick
pacman-contrib

## File Manager

dolphin
ark
ffmpegthumbs
udiskie

## Editors

vim
neovim
code

## Browsers

firefox
firefox-developer-edition
google-chrome

## Development - Core

git
lazygit

## Development - C/C++

clang

## Development - Rust

rust
rust-analyzer

## Development - JavaScript/TypeScript

nodejs
npm
typescript
typescript-language-server

## Development - Python

pyright

## Development - Lua

lua-language-server

## Development - Shell

shellcheck
bash-language-server
tree-sitter-cli

## Media - Video & Audio

vlc
obs-studio
wf-recorder
playerctl
pipewire
pipewire-alsa
pipewire-jack
pipewire-pulse
wireplumber
libpulse
pamixer
pavucontrol
gst-plugin-pipewire

## Media - Music

spotify
spicetify-cli

## Media - Images

loupe

## Office & Documents

libreoffice-fresh
zathura
zathura-pdf-mupdf
okular

## Fonts - Nerd Fonts

ttf-0xproto-nerd
ttf-cascadia-code-nerd
ttf-firacode-nerd
ttf-hack-nerd
ttf-iosevka-nerd
ttf-jetbrains-mono-nerd
ttf-meslo-nerd
ttf-mononoki-nerd
ttf-noto-nerd
ttf-victor-mono-nerd

## Fonts - Unicode & System

noto-fonts
noto-fonts-cjk
noto-fonts-emoji

## Gaming

steam
mangohud
gamemode

## Networking

networkmanager
network-manager-applet
iwd
wireless_tools
wpa_supplicant

## Security

ufw

## Theming & Appearance

kvantum
kvantum-qt5
nwg-look
nwg-displays
qt5ct
qt6ct
qt5-graphicaleffects
qt5-imageformats
qt5-quickcontrols
qt5-quickcontrols2
qt5-wayland
qt6-wayland

## Display & Graphics

vulkan-radeon
xf86-video-amdgpu
xf86-video-ati
xorg-server
xorg-xinit
brightnessctl

## Bluetooth

blueman
bluez
bluez-utils

## Flatpak

flatpak

## Misc

awww
ddcui
nano
wttrbar

## AUR-Only Packages

# These must be installed via yay, not pacman:
# yay -S --needed google-chrome spotify spicetify-cli swayosd-git ddcui wttrbar yay
