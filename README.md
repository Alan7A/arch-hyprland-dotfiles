# 🌟 Alan's Arch Linux + Hyprland Dotfiles

My personal Arch Linux + Hyprland setup. This repository contains my versioned dotfiles, managed with [GNU Stow](https://www.gnu.org/software/stow/), allowing for a clean, modular, and easily replicable configuration.

<div align="center">

[![Hyprland](https://img.shields.io/badge/WM-Hyprland-blue)](https://github.com/hyprwm/Hyprland)
[![Arch Linux](https://img.shields.io/badge/OS-Arch_Linux-blue)](https://archlinux.org/)

</div>

## 📸 Screenshots


<div align="center">
  <img src="misc/previews/screenshot1.png" alt="Desktop Preview 1"/>
  <img src="misc/previews/screenshot2.png" alt="Desktop Preview 2"/>
</div>

## 📦 Main Packages

### System Components

| Category | Packages |
|----------|----------|
| **Desktop** | `hyprland`, `noctalia` (shell, lock screen, idle management, wallpaper and Polkit), `hyprcursor`, `hyprsunset`, `xdg-desktop-portal-hyprland` |
| **Terminal & Shell** | `kitty`, `zsh`, Oh My Zsh, Powerlevel10k, `keychain`, `zoxide`, `eza` |
| **Editors** | `fresh-editor-bin`, `visual-studio-code-bin`, [stet](https://github.com/Alan7A/Stet) |
| **Application Launcher & Clipboard** | `vicinae-bin` |
| **File Managers** | `luciole` (default), `yazi` (in Kitty) |
| **Screenshots & OCR** | `omasnap-bin`, `tesseract`, `tesseract-data-eng`, `tesseract-data-spa` |
| **Media** | `hypriv`, `mpv`, `playerctl`, `cava` |
| **System Utilities** | `paru`, `stow`, `fastfetch`, `btop`, `disktree-bin` |
| **Devices & Connectivity** | `openlogi-bin`, `upower`, `kdeconnect`, `omarchy-flux` |
| **Appearance** | `breezex-cursor-theme`, `numix-circle-icon-theme-git`, `ttf-fira-sans`, `ttf-jetbrains-mono-nerd`, `nwg-look`, `bongocat` |
| **Gaming** | `steam`, `protonplus` |

### Flatpak

- Mission Center
- Easy Effects

## 🛠️ Manual Installation

### 1. Install AUR Helper (paru)

```sh
# Install paru if not installed
sudo pacman -S --needed base-devel git
git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si
```

### 2. Install Required Packages

```sh
# Hyprland and related tools
paru -S --noconfirm \
  hyprland \
  hyprcursor \
  hyprsunset \
  xdg-desktop-portal-hyprland \
  hyprland-qtutils \
  qt5-wayland \
  qt6-wayland \
  hyprqt6engine \
  noctalia

# Terminal and system tools
paru -S --noconfirm \
  fresh-editor-bin \
  fastfetch \
  playerctl \
  stow \
  kitty \
  keychain \
  zsh \
  btop \
  vicinae-bin \
  zoxide \
  eza \
  kdeconnect \
  omarchy-flux \
  yazi \
  luciole \
  7zip \
  resvg \
  cava \
  omasnap-bin \
  disktree-bin \
  tesseract \
  tesseract-data-eng \
  tesseract-data-spa

# Peripheral battery monitor
paru -S --needed upower libnotify python-dbus python-gobject adwaita-icon-theme openlogi-bin

# Programs
paru -S --noconfirm \
  visual-studio-code-bin \
  zen-browser-bin \
  helium-browser-bin \
  sone-bin \
  localsend-bin \
  vesktop-bin \
  obsidian-bin \
  mpv \
  hypriv \
  steam \
  protonplus

# Appearance
paru -S --noconfirm \
  breezex-cursor-theme \
  numix-circle-icon-theme-git \
  gtk-engine-murrine \
  ttf-fira-sans \
  ttf-jetbrains-mono-nerd \
  bongocat \
  adw-gtk-theme \
  nwg-look
```

#### Stet (personal fork)

Install or update [my Stet fork](https://github.com/Alan7A/Stet) from the latest GitHub release on Arch Linux (x86_64).

```sh
curl -fLO https://github.com/Alan7A/Stet/releases/latest/download/stet-x86_64.pkg.tar.zst && \
  sudo pacman -U ./stet-x86_64.pkg.tar.zst
```

To build and install the package from source instead, run the following after installing `base-devel` and Git in step 1.

```sh
sudo pacman -S --needed python
git clone https://github.com/Alan7A/Stet.git ~/Stet
cd ~/Stet
python3 tools/package-source.py
cd .local/package
makepkg -si
```

### 3. Install Flatpak and Applications

```sh
# Install Flatpak
sudo pacman -S flatpak

# Add Flathub repository
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

# Install applications
flatpak install flathub \
  io.missioncenter.MissionCenter \
  com.github.wwmm.easyeffects
```

### Appimages
Add these repos to the CachyOS package installer (AppImage)
- https://github.com/pingdotgg/t3code
- https://github.com/anomalyco/darkline

### 4. Clone and Apply Dotfiles

```sh
git clone https://github.com/Alan7A/arch-hyprland-dotfiles.git ~/dotfiles
cd ~/dotfiles
stow --simulate --verbose --no-folding .
```

Review the simulation before applying changes. If Stow reports a conflict, compare the existing file in your home directory with its counterpart in the repository. Back up the existing file outside the repository and merge any changes you want to keep. Move only the conflicting file out of the way, then repeat the simulation.

Once the simulation reports no conflicts, run the following from `~/dotfiles`. The `--no-folding` option keeps directories such as `~/.config` as real directories and links individual files.

```sh
stow --no-folding .
```

### 5. Change Default Shell to Zsh

```sh
chsh -s /usr/bin/zsh
```

### 6. Install Oh-My-Zsh and plugins

```sh
# Preserve the Stow-managed .zshrc and finish installing plugins before starting Zsh.
KEEP_ZSHRC=yes RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
# Powerlevel10k theme
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
# zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
# zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
```

### 7. Set Luciole as the default file manager and file picker

#### Default file manager

Stow applies the `inode/directory` association from [`.config/mimeapps.list`](.config/mimeapps.list). To set the association manually and verify it, run the following commands.

```sh
xdg-mime default dev.noctalia.luciole.desktop inode/directory
xdg-mime query default inode/directory
```

The query should return `dev.noctalia.luciole.desktop`.

#### Default file picker on Hyprland

Install the portal frontend and the Hyprland and GTK backends. Luciole provides its own FileChooser backend.

```sh
sudo pacman -S --needed xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk
```

Copy the packaged Hyprland portal configuration if you do not already have a user copy.

```sh
portal_config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/xdg-desktop-portal"
mkdir -p "$portal_config_dir"
if [ ! -e "$portal_config_dir/hyprland-portals.conf" ]; then
  cp /usr/share/xdg-desktop-portal/hyprland-portals.conf "$portal_config_dir/"
fi
```

In `hyprland-portals.conf`, add or update `org.freedesktop.impl.portal.FileChooser` under `[preferred]`. Keep the existing `default` and any other entries. The standard Hyprland configuration with Luciole first and GTK as a fallback looks like this.

```ini
[preferred]
default=hyprland;gtk
org.freedesktop.impl.portal.FileChooser=luciole;gtk
```

Reload the portal, then restart an application that uses the FileChooser portal and try its Open or Save dialog. See the [Luciole file picker documentation](https://docs.noctalia.dev/luciole/file-picker/).

```sh
systemctl --user restart xdg-desktop-portal.service
```

### 8. Enable Flux and the peripheral battery monitor

Run these commands as your desktop user in a Hyprland session. Pair the P87-3 over Bluetooth and connect the MX Master 3S via Logi Bolt.

```sh
systemctl --user daemon-reload
systemctl --user enable --now fluxd.service peripheral-battery.timer peripheral-battery-tray.service
```

To verify both readings, run the following commands. OpenLogi can read the receiver directly. If you want to disable its background agent permanently, run `systemctl --user disable --now openlogi-agent.service` first.

```bash
systemctl --user start peripheral-battery.service
journalctl --user -u peripheral-battery.service -n 5 --no-pager
```

In Noctalia’s tray drawer, hover over the battery icon for both levels or
left-click to refresh. Checks run every 15 minutes and resume at login.
Each device alerts once at 20% or below and resets above 25%.

### Troubleshooting

---

#### Git configurations

```sh
git config --global init.defaultBranch main
git config --global core.editor "fresh"
git config --global user.email "you@example.com"
git config --global user.name "Your Name"
```
---

#### Fix dualboot showing different times

```sh
timedatectl set-local-rtc 1
```

---

#### Theme Flatpak apps

- This command makes flatpak apps to use the application's theme
  ```sh
  sudo flatpak override --filesystem=~/.themes
  ```
- Or you can use [stylepak](https://github.com/refi64/stylepak)

---

#### KDE Connect doesn't detect my device

This is most likely because some of the ports kdeconnect needs are not open. You can fix this following these steps:
1. Open firewall-config gui, in the left list, make sure you have selected the zone that your connection uses (for example Wired Connection → Public)
2. At the top, select the Ports tab and click the Add button
3. In the window that opens, In Port enter: `1714-1764` and in Protocol select `TCP`, then click OK
4. Repeat the same process but this time select `UDP` in Protocol.
5. Make sure the configuration is set to Permanent and then click on Options → Reload Firewalld to apply the changes.

As an alternative solution you can try the following commands
```sh
sudo firewall-cmd --permanent --add-port=1714-1764/tcp
sudo firewall-cmd --permanent --add-port=1714-1764/udp
sudo firewall-cmd --reload
```

---

#### Install rEFInd and rEFInd theme Regular

- Install [rEFInd](https://www.rodsbooks.com/refind/)
  ```sh
  sudo pacman -S refind
  sudo refind-install
  ```
- Install [rEFInd theme Regular](https://github.com/bobafetthotmail/refind-theme-regular#refind-theme-regular)
  ```sh
  sudo bash -c "$(curl -fsSL https://raw.githubusercontent.com/bobafetthotmail/refind-theme-regular/master/install.sh)"
  ```
  - Large icon size
