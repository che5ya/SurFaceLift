-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: gnome-shell
Binary: gnome-shell, gnome-shell-common, gnome-shell-extension-prefs
Architecture: linux-any all
Version: 48.7-0+deb13u2
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Jeremy Bícha <jbicha@ubuntu.com>, Marco Trevisan (Treviño) <marco@ubuntu.com>
Homepage: https://gitlab.gnome.org/GNOME/gnome-shell
Standards-Version: 4.7.2
Vcs-Browser: https://salsa.debian.org/gnome-team/gnome-shell
Vcs-Git: https://salsa.debian.org/gnome-team/gnome-shell.git -b debian/trixie
Testsuite: autopkgtest
Testsuite-Triggers: @builddeps@
Build-Depends: appstream, bash-completion, dbus-daemon <!nocheck>, debhelper-compat (= 13), dh-sequence-gir, dh-sequence-gnome, gjs (>= 1.81.2), gir1.2-accountsservice-1.0 <!nocheck>, gir1.2-gcr-4-dev, gir1.2-gdkpixbuf-2.0-dev, gir1.2-gdm-1.0 <!nocheck>, gir1.2-geoclue-2.0 <!nocheck>, gir1.2-gnomebg-4.0 <!nocheck>, gir1.2-gnomedesktop-4.0 <!nocheck>, gir1.2-gweather-4.0 (>= 4.1) <!nocheck>, gir1.2-nma4-1.0 (>= 1.10.4) [linux-any] <!nocheck>, gir1.2-polkitagent-1.0-dev, gir1.2-rsvg-2.0 <!nocheck>, gir1.2-upowerglib-1.0 <!nocheck>, gnome-control-center-dev, gnome-settings-daemon-common (>= 47~rc) <!nocheck>, gobject-introspection (>= 1.80), gsettings-desktop-schemas-dev (>= 48~beta), gtk-doc-tools, libasound2-dev, libatk-bridge2.0-dev, libecal2.0-dev (>= 3.45), libedataserver1.2-dev (>= 3.45), libgcr-4-dev (>= 3.90.0), libgjs-dev (>= 1.81.2), libgl1-mesa-dri <!nocheck>, libglib2.0-dev (>= 2.80), libgnome-autoar-0-dev, libgnome-bluetooth-3.0-dev (>= 3.9.0) [linux-any], libgnome-desktop-4-dev (>= 40), libgnome-menu-3-dev, libgstreamer1.0-dev, libgstreamer-plugins-base1.0-dev, libgtk-4-dev, libibus-1.0-dev, libjson-glib-dev, libmutter-16-dev (>= 48.0), mutter-16-tests (>= 48.0) <!nocheck>, libnm-dev [linux-any], libpipewire-0.3-dev (>= 0.3.49) [linux-any], libpolkit-agent-1-dev, libpulse-dev, libsecret-1-dev, libsystemd-dev [linux-any], libx11-dev, libxfixes-dev, libxml2-dev, mesa-common-dev, meson (>= 0.58.0), mutter (>= 48.0) <!nocheck>, pipewire <!nocheck>, pkgconf, python3-docutils, sassc, systemd-dev [linux-any], xauth <!nocheck>, xvfb <!nocheck>, xwayland <!nocheck>
Package-List:
 gnome-shell deb gnome optional arch=linux-any
 gnome-shell-common deb gnome optional arch=all
 gnome-shell-extension-prefs deb gnome optional arch=linux-any
Checksums-Sha1:
 fc90d8c5a2411064f85144d25c69f4f1b7587d46 2244996 gnome-shell_48.7.orig.tar.xz
 ec2d17eda8e13eb284eda07042ae7e6dcbd82398 53516 gnome-shell_48.7-0+deb13u2.debian.tar.xz
Checksums-Sha256:
 2dff328d5f7e29f8c897bc21caac7d2d443be3c63ae84d7623dec800f23493c3 2244996 gnome-shell_48.7.orig.tar.xz
 7d8cf84547fdde0c4f1b969c9cf01990e9e7035fc559cc15e040bf187d9f7a29 53516 gnome-shell_48.7-0+deb13u2.debian.tar.xz
Files:
 6ac6a325767c91f81e7ee1c076564d39 2244996 gnome-shell_48.7.orig.tar.xz
 4d090b8ffc3e729ca733107dcf559b22 53516 gnome-shell_48.7-0+deb13u2.debian.tar.xz
Dgit: e7d56e4fa8b846a4bc4a1238b0784e3d9a485a01 debian archive/debian/48.7-0+deb13u2 https://git.dgit.debian.org/gnome-shell
Git-Tag-Info: tag=0026dfa900d24db5e7d1fd116abb06cacdccf359 fp=7a073ad1ae694fa25bff62e5235c099d3eb33076
Git-Tag-Tagger: Simon McVittie <smcv@debian.org>

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEN02M5NuW6cvUwJcqYG0ITkaDwHkFAmmHPsoACgkQYG0ITkaD
wHlOdhAA7Mx1J89EwSfmnVrxpC5yykrPtUleE9HW2IxwsO3M9kULDQ00iWp7+Mg+
RjdkYweN2ihKqIdqNbkphrg5nQGJ41NfaVy1ydTHLodAuZZrOUrcgifpGpDgHiKD
fGRxv+dK01ossPRBdcv23zfQRMATnfMw4a+0CdUn77+cOCr3H6/UqIEfytHRGWy4
4O4DR0Udk2AtSQzISTfIEPJ6eHLrGXgDsHvBElqrUbYQyiHnE3YqQ6aFsnxzv53I
kPdzexw05gr0IlkvhQ4uVhHnoTiH/DChijT4wzp5hr9XHUuelaexEwn2NDqRB7CH
WKFvCe3UPUT8MlK0SFNppNygimnZZ3yXgWWgM7951+MEScIoWWAKJZHRm4imo+nC
Ijzpvdk62oUBJWntKx/XFk3DTQ2bRGu4L7LvJXwqeL4l3Ogfulkr19q1M/9rYmZZ
+MrnCFKj3pElrXcJvHJj7bVOK+766KZ/cHB5sb3MHVwQM/4kq9xQGk9EGxibotA+
gFG7/aHnVVOfrvWjE1A+gI8cCjsP5KgZa0DbDVCDVHV3RRcovdeyKB3eiDrUdWoI
HMUMmAdwiRV9YBz3xLlqod75ketxD1cH86IFL/sVJFrOVw+HVepW4qG5dMT2FTwc
8qUo/OXxuzSmfWiyFAWvJSc6bXrNwRGK2a1Xmk+71+agUXumSM8=
=bkNs
-----END PGP SIGNATURE-----
