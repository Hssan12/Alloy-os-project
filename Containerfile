# Alloy OS development image.
# This is a build starting point, not yet an installer or finished desktop.
FROM quay.io/fedora/fedora-bootc:45

LABEL org.opencontainers.image.title="Alloy OS development image"
LABEL org.opencontainers.image.description="Early Fedora bootc base for Alloy OS"

# Install the KDE desktop session and login manager.
# CI will verify that the base image and package names are available.
RUN dnf -y install plasma-desktop plasma-workspace sddm dolphin konsole \
    && dnf clean all

# SELinux remains enabled. Do not add a setenforce workaround here.
