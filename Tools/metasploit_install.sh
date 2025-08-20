#!/bin/bash
# Metasploit Framework Auto Installer for Arch Linux
# Tested on Arch / BlackArch / Arch-based distros

echo "[*] Updating system..."
sudo pacman -Syu --noconfirm

echo "[*] Installing dependencies..."
sudo pacman -S --noconfirm git base-devel wget curl nano postgresql

# Install yay if not installed
if ! command -v yay &> /dev/null
then
    echo "[*] Installing yay (AUR helper)..."
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay || exit
    makepkg -si --noconfirm
    cd ~
fi

echo "[*] Installing Metasploit from AUR..."
yay -S --noconfirm metasploit

echo "[*] Setting up PostgreSQL..."
sudo -iu postgres initdb --locale=$LANG -D '/var/lib/postgres/data'
sudo systemctl enable --now postgresql

echo "[*] Initializing Metasploit database..."
msfdb init

echo "[*] Installation complete! Run Metasploit with: msfconsole"
