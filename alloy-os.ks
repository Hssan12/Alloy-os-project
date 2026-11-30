lang en_US.UTF-8
keyboard us
timezone UTC
selinux --enforcing
firewall --enabled --service=mdns
services --enabled=NetworkManager,systemd-resolved,waydroid-container,pipewire

bootloader --location=mbr
zerombr
clearpart --all --initlabel
part / --size=10000 --fstype=ext4

repo --name=fedora --mirrorlist=https://mirrors.fedoraproject.org/metalink?repo=fedora-$releasever&arch=$basearch
repo --name=updates --mirrorlist=https://mirrors.fedoraproject.org/metalink?repo=updates-released-f$releasever&arch=$basearch

%packages
@core
@base-x
@gnome-desktop
gnome-tweaks
firefox
pipewire
pipewire-pulseaudio
flatpak
gnome-software
wine
wine-core
wine-dxvk
winetricks
waydroid
lxc
-gnome-tour
-gnome-maps
-gnome-weather
-gnome-contacts
%end

%post --erroronfail
cat << 'EOF' > /etc/os-release
NAME="Alloy OS"
VERSION="1.0 (Forged Edition)"
ID=alloyos
ID_LIKE=fedora
VERSION_ID=40
PRETTY_NAME="Alloy OS 1.0"
HOME_URL="https://github.com"
EOF

echo "alloy-os" > /etc/hostname
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

mkdir -p /dev/binderfs
echo "binder /dev/binderfs binder defaults 0 0" >> /etc/fstab

cat << 'EOF' > /usr/share/applications/wine-alloy.desktop
[Desktop Entry]
Name=Alloy Windows App Runner
Exec=wine start /unix %f
Type=Application
MimeType=application/x-ms-dos-executable;application/x-msi;
NoDisplay=true
EOF
%end
