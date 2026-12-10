# 검증 기록

화면과 로그 파일은 빌드 소스 압축의 `evidence/`에 있다.

- AMD64 GNOME Shell `48.7-0+deb13u2+surface1`과 Mutter `48.7-0+deb13u1+surface1`의 Debian DEB 및 소스 패키지를 만들었다. 기존 런타임 심벌을 유지하고 64개 모바일 관련 심벌을 추가했다. 빌드 때 upstream 단위 테스트 실행은 생략했다.
- live-build에서 수정 DEB 여섯 개를 설치했다. 검증 훅에서 해당 버전, Marvell 펌웨어 파일, i965 드라이버, GNOME Wayland 세션 항목 및 모바일 레이아웃 값을 확인했다. 첫 ISO의 Live 계정 생성 누락을 수정하기 위해 `user-setup` 1.107을 준비된 Live 파일 시스템에 설치하고, SquashFS와 ISO를 live-build로 다시 만들었다. 배포 소스의 패키지 목록과 검증 훅에도 반영했다.
- 수정 ISO의 SHA256을 호스트에서 검증했다. El Torito UEFI 및 BIOS 부팅 항목을 확인했다. QEMU는 Ivy Bridge CPU 모델, 4GB RAM, Debian OVMF 및 가상 GPU를 사용했다. 이 VM의 Secure Boot는 꺼져 있었다.
- ISO를 읽기 전용 USB 대용량 저장 장치로 연결한 별도 VM에서 UEFI가 USB로 부팅하고 GRUB의 Live 및 설치 메뉴를 표시했다. Live 항목의 커널이 USB를 `/dev/sda`로 인식했고, GNOME Mobile 자동 로그인까지 완료했다. `06-usb-uefi-serial.txt`, `usb-uefi-menu.png`, `usb-live-kernel.png`, `usb-gnome-mobile.png`에 기록했다.
- 수정 ISO로 부팅해 `surface` 자동 로그인과 모바일 앱 그리드를 확인했다. 콘솔에서 EFI 플랫폼 비트 수 `64`, 그래픽 세션 `Type=wayland`, `force-mobile-layout=true`, 설치된 Shell/Mutter 버전 및 Console 프로세스를 확인했다. 화면 기록은 `live-gnome-mobile.png`와 `live-session-check.png`에 있다.
- 같은 ISO의 그래픽 Debian Installer에서 전용 빈 가상 디스크 `/dev/vda`에 설치했다. 설치 로그에서 `live-installer`가 `/cdrom/live/filesystem.squashfs`를 사용함을 확인했다. 재부팅 시 UEFI가 가상 디스크에서 `\EFI\debian\grubx64.efi`를 실행했다. ISO를 가상 드라이브에서 꺼낸 뒤 설치 계정이 표시된 GDM 화면을 확인했다. `installer-start.png`, `installer-copy-log.png`, `05-installer-uefi-serial.txt`, `installed-gdm.png`를 참고한다.
- 설치 계정으로 비밀번호를 입력해 GNOME Mobile에 로그인했고, Console 실행과 `Type=wayland`를 확인했다. Linux 콘솔에서 루트가 `/dev/vda2`에 마운트됐고, 설치 완료 표식과 커스텀 패키지 버전이 유지된 것을 확인했다. `installed-gnome-mobile.png`, `installed-disk-check.png`, `installed-session-check.png`를 참고한다.
- 설치 후 `sudo apt-get update`가 `trixie`, `trixie-updates`, `trixie-security`와 ISO에 포함된 로컬 패키지 인덱스를 읽고 오류 없이 끝났다. `/packages` 아래의 파일을 시스템 소유로 맞춘 뒤 로컬 저장소에서 포트 버전의 `gnome-shell`과 `libmutter-16-0`을 재설치했다. `installed-apt-sources.png`, `installed-apt-update.png`, `installed-apt-reinstall.png`에 기록했다.
- ISO는 Apple Silicon의 Debian 가상 머신에서 amd64 패키지를 빌드하고 live-build 단계를 실행해 만들었다. 새 amd64 빌더에서 배포 스크립트 전체를 처음부터 재실행하는 검증은 생략했다.
- 실제 Surface의 Wi-Fi, Wacom, Type Cover, 센서, 절전 복귀, i915/i965 실물 가속, 온도 및 OTT 재생은 이 검증에 포함되지 않았다.
