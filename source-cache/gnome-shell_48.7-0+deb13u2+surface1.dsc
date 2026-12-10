Format: 3.0 (quilt)
Source: gnome-shell
Binary: gnome-shell, gnome-shell-common, gnome-shell-extension-prefs
Architecture: linux-any all
Version: 48.7-0+deb13u2+surface1
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Jeremy Bícha <jbicha@ubuntu.com>, Marco Trevisan (Treviño) <marco@ubuntu.com>
Homepage: https://gitlab.gnome.org/GNOME/gnome-shell
Standards-Version: 4.7.2
Vcs-Browser: https://salsa.debian.org/gnome-team/gnome-shell
Vcs-Git: https://salsa.debian.org/gnome-team/gnome-shell.git -b debian/trixie
Testsuite: autopkgtest
Testsuite-Triggers: @builddeps@
Build-Depends: appstream, bash-completion, dbus-daemon <!nocheck>, debhelper-compat (= 13), dh-sequence-gir, dh-sequence-gnome, gjs (>= 1.81.2), gir1.2-accountsservice-1.0 <!nocheck>, gir1.2-gcr-4-dev, gir1.2-gdkpixbuf-2.0-dev, gir1.2-gdm-1.0 <!nocheck>, gir1.2-geoclue-2.0 <!nocheck>, gir1.2-gnomebg-4.0 <!nocheck>, gir1.2-gnomedesktop-4.0 <!nocheck>, gir1.2-gweather-4.0 (>= 4.1) <!nocheck>, gir1.2-nma4-1.0 (>= 1.10.4) [linux-any] <!nocheck>, gir1.2-polkitagent-1.0-dev, gir1.2-rsvg-2.0 <!nocheck>, gir1.2-upowerglib-1.0 <!nocheck>, gnome-control-center-dev, gnome-settings-daemon-common (>= 47~rc) <!nocheck>, gobject-introspection (>= 1.80), gsettings-desktop-schemas-dev (>= 48~beta), gtk-doc-tools, libasound2-dev, libatk-bridge2.0-dev, libecal2.0-dev (>= 3.45), libedataserver1.2-dev (>= 3.45), libgcr-4-dev (>= 3.90.0), libgjs-dev (>= 1.81.2), libgl1-mesa-dri <!nocheck>, libglib2.0-dev (>= 2.80), libgnome-autoar-0-dev, libgnome-bluetooth-3.0-dev (>= 3.9.0) [linux-any], libgnome-desktop-4-dev (>= 40), libgnome-menu-3-dev, libgstreamer1.0-dev, libgstreamer-plugins-base1.0-dev, libgtk-4-dev, libibus-1.0-dev, libjson-glib-dev, libmutter-16-dev (= 48.7-0+deb13u1+surface1), mutter-16-tests (>= 48.0) <!nocheck>, libnm-dev [linux-any], libpipewire-0.3-dev (>= 0.3.49) [linux-any], libpolkit-agent-1-dev, libpulse-dev, libsecret-1-dev, libsystemd-dev [linux-any], libx11-dev, libxfixes-dev, libxml2-dev, mesa-common-dev, meson (>= 0.58.0), mutter (>= 48.0) <!nocheck>, pipewire <!nocheck>, pkgconf, python3-docutils, sassc, systemd-dev [linux-any], xauth <!nocheck>, xvfb <!nocheck>, xwayland <!nocheck>
Package-List:
 gnome-shell deb gnome optional arch=linux-any
 gnome-shell-common deb gnome optional arch=all
 gnome-shell-extension-prefs deb gnome optional arch=linux-any
Checksums-Sha1:
 fc90d8c5a2411064f85144d25c69f4f1b7587d46 2244996 gnome-shell_48.7.orig.tar.xz
 3196c0743a06a9f5571e2530f2610478d042b482 199128 gnome-shell_48.7-0+deb13u2+surface1.debian.tar.xz
Checksums-Sha256:
 2dff328d5f7e29f8c897bc21caac7d2d443be3c63ae84d7623dec800f23493c3 2244996 gnome-shell_48.7.orig.tar.xz
 e7754ad74f7331264f124790486f0cbb25352dd7d54a9685ba71ca3a82ccf9cd 199128 gnome-shell_48.7-0+deb13u2+surface1.debian.tar.xz
Files:
 6ac6a325767c91f81e7ee1c076564d39 2244996 gnome-shell_48.7.orig.tar.xz
 594e482f910c32b05bced397cfcd1aa0 199128 gnome-shell_48.7-0+deb13u2+surface1.debian.tar.xz
