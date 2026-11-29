# Base this on the official Fedora Workstation Live system so it boots anywhere
%include /usr/share/spin-kickstarts/fedora-live-workstation.ks

%packages
# Web Browser
firefox

# Windows App Support (.exe and .msi)
wine
wine-core
winetricks
cabextract

# Android App Support (.apk)
waydroid
lxc
android-tools

# Linux App Store & Polish
flatpak
gnome-tweaks

# Remove Bloatware
-gnome-tour
-gnome-maps
-gnome-weather
-gnome-contacts
-rhythmbox
%end

%post --erroronfail
# 1. Brand the System as Alloy OS
cat << 'EOF' > /etc/os-release
NAME="Alloy OS"
VERSION="1.0 (Forged Edition)"
ID=alloyos
ID_LIKE=fedora
VERSION_ID=40
PRETTY_NAME="Alloy OS 1.0"
HOME_URL="https://github.com"
EOF

# 2. Set the default computer name
echo "alloy-os" > /etc/hostname

# 3. Enable Flathub for all Linux apps
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# 4. Prepare Android (Waydroid) Container Service
systemctl enable waydroid-container.service

# 5. Make Windows .exe files open with Wine by double-clicking
cat << 'EOF' > /usr/share/applications/wine-alloy.desktop
[Desktop Entry]
Name=Alloy Windows App Runner
Exec=wine start /unix %f
Type=Application
MimeType=application/x-ms-dos-executable;application/x-msi;
NoDisplay=true
EOF
%end
