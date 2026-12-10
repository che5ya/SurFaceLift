-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: mutter
Binary: mutter, mutter-16-tests, gir1.2-mutter-16, libmutter-16-0, libmutter-16-dev, libmutter-test-16, mutter-common, mutter-common-bin
Architecture: linux-any all
Version: 48.7-0+deb13u1
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Jeremy Bícha <jbicha@ubuntu.com>
Homepage: https://mutter.gnome.org/
Standards-Version: 4.7.0
Vcs-Browser: https://salsa.debian.org/gnome-team/mutter
Vcs-Git: https://salsa.debian.org/gnome-team/mutter.git -b debian/trixie
Testsuite: autopkgtest
Testsuite-Triggers: @builddeps@, build-essential, dbus-daemon, gnome-desktop-testing, xauth, xvfb
Build-Depends: debhelper-compat (= 13), dh-exec, dh-sequence-gir, dh-sequence-gnome, at-spi2-core <!nocheck>, adwaita-icon-theme <!nocheck>, bash-completion, dbus-daemon <!nocheck>, dmz-cursor-theme <!nocheck>, gir1.2-atk-1.0-dev, gir1.2-cairo-1.0-dev, gir1.2-gdesktopenums-3.0-dev, gir1.2-gio-2.0-dev, gir1.2-gl-1.0-dev, gir1.2-gobject-2.0-dev, gir1.2-graphene-1.0-dev, gir1.2-pango-1.0-dev, gir1.2-pangocairo-1.0-dev, gir1.2-xfixes-4.0-dev, gir1.2-xlib-2.0-dev, gnome-control-center-data, gnome-pkg-tools, gnome-settings-daemon-common <!nocheck>, gnome-settings-daemon-dev, gobject-introspection (>= 1.80), gsettings-desktop-schemas-dev (>= 40~alpha), gtk-doc-tools, libei-dev (>= 1.3.901), libeis-dev (>= 1.3.901), libcairo2-dev, libcanberra-gtk3-dev, libcolord-dev, libdisplay-info-dev (>= 0.2), libdrm-dev (>= 2.4.118), libegl1-mesa-dev, libfribidi-dev, libgbm-dev (>= 21.3), libgdk-pixbuf-2.0-dev, libgl-dev, libgles-dev, libglib2.0-dev (>= 2.76), libgnome-desktop-4-dev, libgraphene-1.0-dev, libgtk-3-dev <!nocheck>, libgtk-4-dev, libgudev-1.0-dev (>= 238), libice-dev, libinput-dev (>= 1.27.0), libjson-glib-dev, liblcms2-dev, libnvidia-egl-wayland-dev, libpam0g-dev, libpango1.0-dev, libpipewire-0.3-dev (>= 1.2.0), libpixman-1-dev (>= 0.42), libsm-dev, libstartup-notification0-dev, libsysprof-6-dev [amd64 arm64 armel armhf mips64el ppc64el riscv64 s390x], libsysprof-capture-4-dev (>= 3.40.1) [amd64 arm64 armel armhf mips64el ppc64el riscv64 s390x], libsystemd-dev, libwacom-dev, libwayland-dev (>= 1.23), libxau-dev, libx11-dev, libx11-xcb-dev, libxcb-randr0-dev, libxcb-res0-dev, libxcomposite-dev, libxcursor-dev, libxdamage-dev, libxext-dev, libxfixes-dev, libxi-dev, libxinerama-dev, libxkbcommon-dev, libxkbcommon-x11-dev, libxkbfile-dev, libxrandr-dev, libxrender-dev, meson (>= 1.3.0), pipewire <!nocheck>, pkgconf, python3-argcomplete, python3-dbus <!nocheck>, python3-dbusmock, python3-docutils, sysprof [amd64 arm64 armel armhf mips64el ppc64el riscv64 s390x], systemd-dev, wayland-protocols (>= 1.41), wireplumber <!nocheck>, xauth <!nocheck>, xcvt:native, xkb-data, xvfb, xwayland (>= 2:23.1.0), zenity
Package-List:
 gir1.2-mutter-16 deb introspection optional arch=linux-any
 libmutter-16-0 deb libs optional arch=linux-any
 libmutter-16-dev deb libdevel optional arch=linux-any
 libmutter-test-16 deb libs optional arch=linux-any
 mutter deb x11 optional arch=linux-any
 mutter-16-tests deb x11 optional arch=linux-any
 mutter-common deb misc optional arch=all
 mutter-common-bin deb misc optional arch=linux-any
Checksums-Sha1:
 6c93a16fbc9815d3245455f2c5d2d4b3f6b3c051 8386684 mutter_48.7.orig.tar.xz
 dfe197c76c2fa5f12eb46d28ead67d8a6196fe26 82672 mutter_48.7-0+deb13u1.debian.tar.xz
Checksums-Sha256:
 ec102aa3cbb0e39001206627aca3055314555f70609de5e6c2b7efcd1fa90f20 8386684 mutter_48.7.orig.tar.xz
 0d39be3958b81b0832dc3eea40f5b3c3d8575cc17ecb8fb98e46bcbaf7b68952 82672 mutter_48.7-0+deb13u1.debian.tar.xz
Files:
 9795e6ee5431ec82e12e9fdd3ac07aed 8386684 mutter_48.7.orig.tar.xz
 e766c4e0713c2dabebb9741bee884ea5 82672 mutter_48.7-0+deb13u1.debian.tar.xz
Dgit: ed1220aad9cd29354be46b43c617ed73c39b5fe9 debian archive/debian/48.7-0+deb13u1 https://git.dgit.debian.org/mutter

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEegc60a5pT6Jb/2LlI1wJnT6zMHYFAmk8jhMACgkQI1wJnT6z
MHY77Q//Uq9TSS3XDqwo4QGD6/gLnBb/+0ch2SaxJLDwE5QoSiNnkgquP0l909Os
v355zxmJGzoXcPyzYOEJe/22XZq6F6baNc3ATwaE0s2TsOLN5O0EAr0s/9rUcyKT
6WwOS9/rLkwV8gVploEpy4hxfa9hn4FEglg3fi6e3HteO+LIhBkAaYGrwvDVbEVA
ZfofLMxRIB7fJ99GRkUuM1wA9vV4p3WAAXrxhvDejjTpSixEdbWj1GDEFG/U/OqF
lg3v3mzS2j7PdVp2RVwUjuVJbBNKzH+kKs3RZ+UifLqYhu+R3ND8UbxgzLXUrIgQ
IdAzdphZ1mVombQPd59kxVIMmQCjlVRUmcYBkVFSk7SiYFC0wOWoZaOfIRjgdLxb
CYpUqAETHevynW2/3E4/eBORMOkeTPP38/bb9k2In6GeN163VlVEwpDf3cF4wEM1
LNJ0a1VgdCaDAuVlPkJags5ryLXoNwF7gUEYcZJpTU+Xc16RqSsn8BgMlJwQBsJQ
5dKmaxY4pF6Ic/VZpKFsYdD465YPFDvZnchcGeQW90Qq1n0NEV8VVDpVuCY8QKR+
iB5WzFO9snu9kQLy48qy5zZEPxQsdxbv+q1IJbHBgNEz3KxG2hm/oz1sUw4szo7Y
7bvKwJ4S8lM2/r4yyBUdh2zB6UHNNdhp1TNrL3ugihA7WhcClgc=
=hK7x
-----END PGP SIGNATURE-----
