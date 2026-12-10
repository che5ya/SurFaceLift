# SurFaceLift

A lightweight, touch-optimized Debian 13 (Trixie) x64 distribution powered by GNOME Mobile, purpose-built to breathe new life into the 1st-gen Microsoft Surface Pro.

The amd64 hybrid ISO provides a UEFI Live session and a graphical Debian installer. The first build was verified in a 4 GB Ivy Bridge VM for Live USB boot, installation to a virtual disk, and GNOME Wayland login after reboot. Testing on a physical Surface Pro, Secure Boot, and streaming DRM playback remains pending.

- [Download the v0.1.0 preview and SHA-256 checksums](https://github.com/che5ya/SurFaceLift/releases/tag/v0.1.0)
- [한국어 빌드·설치·검증 안내](README.ko.md)
- [VM 검증 기록과 화면](evidence/VM-TESTS.ko.md)
- [Upstream sources, ABI, and licenses](UPSTREAM.md) (Korean)

The build uses the Debian 13 GNOME Shell and Mutter packages with the GNOME Mobile changes applied on top. The installer retains Debian's standard and security repositories. New Debian Shell and Mutter security releases require a fresh port build. The release's package manifest records the included Debian versions. Upstream source terms and copyright notices are in [COPYING](COPYING), [notices](notices/), and the Debian source archives in [source-cache](source-cache/).
