# Archangel

Arch Linux + HyDE (Hyprland) dotfiles and system configuration.

## Overview

| Component | Tool |
|---|---|
| OS | Arch Linux |
| WM | Hyprland (via HyDE) |
| Bar | Waybar |
| Terminal | Kitty |
| Shell | Zsh + Oh My Zsh + Starship |
| Launcher | Rofi |
| Notifications | Dunst |
| File Manager | Dolphin |
| Browser | Firefox, Google Chrome |
| Editor | VS Code, Vim, Neovim |
| Font | CaskaydiaCove Nerd Font Mono |
| Theme | HyDE Wallbash (dynamic) |
| Screenshots | grim + slurp (Super+Shift+S) |

## Quick Setup

```bash
git clone git@github.com:AryanDhiman10/archangel.git
cd archangel
./install.sh
```

The install script will:
1. Install all packages (pacman + yay)
2. Deploy config files to `~/.config/`
3. Set up zsh plugins (autosuggestions, syntax highlighting)

## Manual Steps After Install

1. **SSH keys**: `ssh-keygen -t ed25519 -C "your@email.com"`
2. **Git config**: `git config --global user.name "Your Name"`
3. **Firewall**: `sudo ufw enable`
4. **Reboot**

## Directory Structure

```
archangel/
  configs/
    hypr/         Hyprland + HyDE config (keybindings, animations, shaders, etc.)
    kitty/        Terminal config
    dunst/        Notification daemon
    fastfetch/    System info display
    rofi/         Application launcher theme
    waybar/       Status bar config and styles
    wlogout/      Logout menu layouts and icons
    starship/     Prompt config
    hyde/         HyDE config.toml
  shell/
    .zshrc        Zsh configuration
    .gitconfig    Git identity and preferences
  packages.md     Categorized list of all installed packages
  install.sh      One-command setup script
```

## Key Shortcuts

| Shortcut | Action |
|---|---|
| Super + T | Open terminal |
| Super + W | Close window |
| Super + Q | Toggle floating |
| Super + E | File explorer |
| Super + C | Text editor |
| Super + B | Browser |
| Super + A | App launcher (Rofi) |
| Super + Shift + S | Screenshot (select area) |
| Super + P | Screenshot (select area) |
| Super + L | Lock screen |
| Super + / | Keybindings hint |
| Alt + Tab | Cycle focus |
| Super + 1-0 | Switch workspace |
