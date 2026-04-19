!#bin/bash
echo "Installing Minimal Desktop Environment labwc+eww+wbg+regreet"
sudo pacman -S \
  base base-devel linux-cachyos-x86_64-v3 linux-cachyos-x86_64-v3-headers \
  seatd seatd-s6 dbus dbus-s6 dash fish \
  networkmanager networkmanager-s6 nftables nftables-s6 chrony chrony-s6 \
  pipewire wireplumber pipewire-pulse pipewire-alsa pulsemixer \
  bluez bluez-s6 bluez-utils \
  labwc wbg mako eww wtype brightnessctl jq polkit \
  greetd greetd-s6 greetd-regreet accountsservice \
  foot pcmanfm-gtk3 wofi neovim \
  xorg-xwayland
#
echo "Enabling core services"
sudo s6-db-reload
sudo s6-rc-bundle-update default add seatd
sudo s6-rc-bundle-update default add dbus
sudo s6-rc-bundle-update default add NetworkManager
sudo s6-rc-bundle-update default add nftables
sudo s6-rc-bundle-update default add chronyd
sudo s6-rc-bundle-update default add bluetoothd
sudo s6-rc-bundle-update default add greetd
#
echo "Switching from bash to dash"
# Symlink the system shell to dash
sudo ln -sfT /bin/dash /bin/sh

# Set your user's default interactive shell to fish
chsh -s /usr/bin/fish