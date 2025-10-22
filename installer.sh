#!/bin/bash

# ---- ERROR FUNCTION ----
error_exit() {
    echo -e "ERROR: $1"
    exit 1
}

# ---- CHECK INTERNET ----
echo -e "Checking internet connection..."
ping -c 1 archlinux.org &>/dev/null || error_exit "No internet connection. Connect and try again."

# ---- CHECK ROOT ----
if [ "$EUID" -ne 0 ]; then
    error_exit "Please run this script as root (sudo)."
fi

# ---- CHECK DISTRO ----
if ! grep -qi "arch" /etc/os-release; then
    error_exit "This script is only for Arch Linux systems."
fi

# ---- UPDATE SYSTEM ----
echo -e "Updating system packages..."
pacman -Syyu --noconfirm || error_exit "Failed to update system."

# ---- INSTALL BASE PACKAGES ----
echo -e "Installing required packages..."
pacman -S --needed --noconfirm \
    alacritty brightnessctl dmenu feh git go \
    noto-fonts noto-fonts-cjk noto-fonts-emoji noto-fonts-extra \
    nvim pacman picom playerctl scrot sudo xclip \
    xorg-server xorg-xinit xorg-xrandr xorg-xsetroot || error_exit "Failed to install packages."

# ---- CREATE DIRECTORIES ----
echo -e "Creating directories..."
mkdir -p ~/public-repos || error_exit "Failed to create ~/public-repos directory."
mkdir -p ~/.config || error_exit "Failed to create ~/.config directory."

# ---- CLONE YAY ----
echo -e "Cloning yay AUR helper..."
cd ~/public-repos || error_exit "Failed to access ~/public-repos"
git clone https://aur.archlinux.org/yay.git || error_exit "Failed to clone yay."

# ---- INSTALL YAY ----
cd yay || error_exit "Failed to enter yay directory."
sudo -u "$SUDO_USER" makepkg -si --noconfirm || error_exit "Failed to build yay."

# ---- INSTALL AUR PACKAGES ----
echo -e "Installing AUR packages (google-chrome, jamesdsp)..."
sudo -u "$SUDO_USER" yay -S --noconfirm google-chrome jamesdsp || error_exit "Failed to install AUR packages."

# ---- CLONE DWM ----
echo -e "Cloning DWM..."
cd ~/public-repos || error_exit "Failed to access ~/public-repos"
git clone https://git.suckless.org/dwm || error_exit "Failed to clone dwm."

# ---- COPY FILES ----
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SETUP_DIR="$SCRIPT_DIR/setup-files"

echo -e "Copying configuration files..."

# X11
cp "$SETUP_DIR/40-touchpad.conf" /etc/X11/xorg.conf.d/ || error_exit "Failed to copy touchpad config."

# CONFIG FILES
cp "$SETUP_DIR/config/image.jpg" "$SETUP_DIR/config/picom.conf" "$SETUP_DIR/config/screenshot.sh" \
   "$SETUP_DIR/config/screenshotsel.sh" "$SETUP_DIR/config/status" ~/.config/ || error_exit "Failed to copy config files."

cp -r "$SETUP_DIR/config/alacritty" "$SETUP_DIR/config/jamesdsp" ~/.config/ || error_exit "Failed to copy config folders."

# DWM CONFIGS
cp "$SETUP_DIR/dwm/config.h" "$SETUP_DIR/dwm/dwm.c" ~/public-repos/dwm/ || error_exit "Failed to copy dwm configs."

# ICONS
cp -r "$SETUP_DIR/icons" ~ || error_exit "Failed to copy icons."
mv ~/icons ~/.icons

# XINITRC
cp "$SETUP_DIR/xinitrc" ~ || error_exit "Failed to copy xinitrc."
mv ~/xinitrc ~/.xinitrc

# ---- BUILD DWM ----
echo -e "Building DWM..."
cd ~/public-repos/dwm || error_exit "Failed to access DWM directory."
make clean install || error_exit "Failed to build/install DWM."

# ---- DONE ----
echo -e "Setup complete!"
echo -e "You can now start DWM with 'startx'."

