# Surface Pro 1용 Debian 13 GNOME Mobile

Microsoft Surface Pro 1세대의 64비트 UEFI, Core i5-3317U, Intel HD Graphics 4000, 4GB RAM, Wacom EMR 및 Type Cover를 목표로 한 실험용 포트다. Debian 13 amd64 패키징에서 GNOME Shell과 Mutter를 빌드하며, Debian Installer의 Live 방식으로 설치 미디어를 구성한다. [소스·라이선스 기록](UPSTREAM.md)을 함께 읽는다.

## 빌드

디스크 여유가 25GB 이상인 전용 Debian 13 amd64 VM을 사용한다. 빌드 중 APT 패키지와 커스텀 Mutter를 이 VM에 설치하므로 실제 Surface와 일상용 Debian 시스템은 빌드 머신으로 사용하지 않는다. Apple Silicon Mac에서는 amd64 에뮬레이션이 필요하며 컴파일과 압축 속도가 느릴 수 있다.

APT 소스에 `trixie`, `trixie-updates`, `trixie-security`의 `deb`와 `deb-src`를 활성화한다. 패키지 영역에는 `main`과 `non-free-firmware`를 포함한다. `deb822` 형식이면 각 Debian 항목의 `Types: deb deb-src`와 `Components: main non-free-firmware`를 확인한다. 먼저 공식 아카이브에서 패키지를 설치하고, 일반 사용자로 소스 디렉토리에서 나머지 명령을 실행한다.

```sh
sudo apt-get update
sudo apt-get install --no-install-recommends \
  build-essential ca-certificates curl debian-keyring dpkg-dev fakeroot git quilt \
  live-build debootstrap squashfs-tools xorriso dosfstools mtools \
  isolinux syslinux-common grub-efi-amd64-bin apt-utils gdisk rsync
sudo apt-get build-dep --no-install-recommends mutter gnome-shell

./tools/build-packages
./tools/build-iso
```

패키지 테스트를 생략하는 초기 컴파일 검사는 `DEB_BUILD_PROFILES=nocheck`로 의존성을 설치한 뒤 `DEB_BUILD_OPTIONS="nocheck parallel=4" ./tools/build-packages`로 실행할 수 있다. 단계별로 확인할 때는 `./tools/build-packages mutter`를 먼저 실행하고 `./tools/build-packages gnome-shell`을 실행한다. 산출물은 `build/packages/`와 `build/iso/`에 들어간다. 로그가 필요하면 두 명령의 표준 출력과 오류 출력을 각각 보존한다.

압축 파일의 `source-cache/`에는 빌드에 사용한 Debian 원본이 들어 있다. 빌더는 원본을 `sources.lock`의 SHA256으로 검사한다. 같은 폴더의 `+surface1.dsc`와 해당 Debian tar는 이 빌드에서 생성한 패치 적용 소스 패키지다. 프로젝트의 릴리스 번호, 날짜, 포팅 패치, 이미지 설정은 고정돼 있다. 기본 미러의 패키지와 설치 프로그램은 Debian 업데이트 시점에 따라 바뀌므로 동일한 ISO 해시는 별도로 보장되지 않는다. 같은 입력을 보존하려면 빌드에 사용한 APT 미러 내용, 패키지 버전 목록과 도구 버전도 보관한다. 더 새 Debian Shell 또는 Mutter 소스를 APT에서 발견하면 패치 재검토를 위해 빌드를 중단한다. 설치 후 커스텀 Shell과 Mutter 갱신은 같은 빌드의 패키지 세트를 함께 적용한다. Live 빌드 때에는 같은 빌드의 여섯 런타임 DEB를 live-build의 로컬 저장소에 넣는다. 설치한 시스템의 일반 Debian 보안 업데이트는 공식 APT에서 받는다. 커스텀 패키지 자체의 보안 업데이트는 새 Debian 버전에 포트를 다시 올려야 한다.

## ISO 부팅과 설치

1. 이미지 옆의 SHA256 파일을 사용해 무결성을 확인한다. Linux에서는 `sha256sum -c debian-13-gnome-mobile-surface-pro1-amd64.iso.sha256`, macOS에서는 `shasum -a 256 -c debian-13-gnome-mobile-surface-pro1-amd64.iso.sha256`을 ISO가 있는 폴더에서 실행한다.
2. VM 검증을 먼저 한다. Debian에 `qemu-system-x86`, `qemu-utils`, `ovmf`를 설치한 뒤 `./tools/test-vm /경로/이미지.iso`를 실행한다. 일반 사용자 권한으로 새 가상 디스크를 생성한다. Live 세션과 설치 메뉴를 확인하고, 설치한 VM은 같은 폴더에서 `BOOT_INSTALLED=1 ./tools/test-vm /경로/이미지.iso`로 다시 부팅한다.
3. Surface 데이터를 백업한다. 이미지 기록 앱에서 대상이 USB인지 확인하고 ISO를 이미지 모드로 기록한다. 이 작업은 선택한 USB의 기존 데이터를 지운다. Type Cover, USB, 전원 어댑터를 연결한 상태로 Surface를 끈다. 볼륨 낮추기 버튼을 누른 채 전원 버튼을 눌러 USB로 시작한다. USB가 거부되면 전원을 끄고 볼륨 높이기 버튼과 전원으로 UEFI에 들어간 뒤 Secure Boot 설정을 확인한다. 변경하기 전에 Windows 복구 키와 원래 설정을 기록한다. [Microsoft USB 부팅 안내](https://support.microsoft.com/en-us/surface/drivers-firmware/boot-surface-from-a-usb-device)
4. 처음에는 GRUB에서 Live 항목을 선택한다. 자동 로그인되지 않으면 Live 계정 `surface`와 Debian Live 기본 암호 `live`를 사용한다. 아래 항목을 점검한 뒤 설치를 결정한다. 설치할 때는 GRUB의 Start installer에서 대상 디스크와 파티션을 직접 검토한다. 설치 프로그램에서 Wi-Fi를 사용할 수 없으면 네트워크 없이 진행하고 첫 재부팅 후 확인한다. `디스크 전체 사용`은 Windows와 기존 복구 파티션을 지울 수 있다. 기존 Windows를 보존할 경우 먼저 백업과 파티션 계획을 마련한다.
5. 설치가 끝나면 USB를 분리하고 재부팅한다. 만든 사용자 계정으로 GNOME Wayland에 로그인한다. 한국어는 설치 프로그램의 언어 또는 GNOME의 지역 및 언어 설정에서 선택하고, 한글 입력은 입력 소스의 IBus Hangul을 추가한다.

설치한 시스템에서도 셸 프롬프트에 `(live)`가 표시될 수 있다. `findmnt -n -o SOURCE /`로 실제 루트 파일 시스템을 확인한다. `/packages`에는 ISO에 포함된 여섯 개의 커스텀 DEB가 남는다. 설치 직후 `sudo chown root:root /packages/*.deb`를 실행해 로컬 APT 저장소의 패키지 파일도 시스템 소유로 맞춘다.

## Surface 확인 순서

| 확인 대상 | 점검 방법 |
| --- | --- |
| UEFI와 GNOME | `test -d /sys/firmware/efi && echo UEFI`, `echo "$XDG_SESSION_TYPE"`, `gnome-shell --version`, `gsettings get org.gnome.shell force-mobile-layout`. 설치 재부팅 후에도 확인한다. |
| 터치·Type Cover | 화면 스와이프, 커버 착탈, 키 입력, 터치패드, 재연결을 순서대로 시험한다. GNOME 접근성의 화면 키보드를 사용해 터치 입력 상자에서 확인한다. `sudo libinput list-devices`로 감지 여부를 확인한다. |
| Wacom EMR | `libwacom-list-local-devices`를 실행하고, Xournal++에서 펜 필압·지우개·터치와 펜 동시 사용을 직접 시험한다. |
| 자동 회전·밝기 | `monitor-sensor`에서 가속도계 이벤트를 본다. Type Cover 연결 전후를 비교하고 GNOME 회전 잠금을 확인한다. GNOME에서 밝기 슬라이더와 자동 밝기를 확인한다. |
| i915 및 Mesa | `lspci -nnk`로 그래픽 드라이버가 `i915`인지 보고 `glxinfo -B`로 렌더러를 확인한다. Wayland의 `glxinfo`는 Xwayland 클라이언트라는 점에 유의한다. |
| VA-API와 MPV | `LIBVA_DRIVER_NAME=i965 vainfo --display drm --device /dev/dri/renderD128`에서 `VAProfileH264`와 `VAEntrypointVLD`를 확인한다. `LIBVA_DRIVER_NAME=i965 mpv --hwdec=auto-safe sample-h264.mp4`의 하드웨어 디코딩 로그와 프레임 드롭을 확인한다. 장치 경로가 다르면 지정 값을 조정한다. |
| Wi-Fi·오디오 | `nmcli device`와 `nmcli device wifi list`로 Marvell 장치를 확인한다. `journalctl -b -k -g 'mwifiex\|firmware'`와 `wpctl status`를 확인하고 절전 후 재연결·오디오를 시험한다. |
| SMB | 파일 앱 주소 창에 `smb://서버/공유이름`을 입력해 목록과 인증을 확인한다. |
| Firefox ESR DRM | `about:policies`에서 `EncryptedMediaExtensions`를 확인한다. 인터넷 연결 후 Firefox의 DRM 설정과 `about:addons`의 Widevine을 확인한 다음 서비스에서 직접 재생한다. |
| 전력·발열 | 같은 밝기와 재생 콘텐츠로 유휴/동영상 재생 10분씩 비교한다. 전원 연결 상태, 영상 코덱, 배터리 사용량, 스로틀링과 팬 동작을 기록한다. 배터리에서 절전하고 복귀, Wi-Fi 및 입력 장치를 확인한다. |

기본 구성은 화면 유휴 5분, 배터리 유휴 30분 후 절전을 요청한다. AC 사용 중에는 자동 절전을 요청하지 않는다. 커널의 CPU 주파수·열 제한 기본값을 그대로 쓰고, 별도 CPU 튜닝 데몬과 휴대폰용 CPU 부스트 코드를 사용하지 않는다. GNOME 및 Nautilus 의존성으로 필요한 데몬은 패키지 관리에 맡긴다. 전화·문자 앱과 GNOME 전체 데스크톱 묶음, Samba 서버는 명시적으로 설치하지 않는다.

Ivy Bridge는 i965 VA-API의 H.264 디코딩 대상이다. 최신 웹 영상의 VP9, AV1이나 서비스별 스트림은 소프트웨어 디코딩을 사용할 수 있다. Firefox는 필요할 때 Widevine을 다운로드하며, OTT 로그인·해상도·재생 가능 여부와 Firefox의 하드웨어 디코딩은 실물에서 별도로 확인해야 한다. [Intel 코덱 표](https://github.com/intel/intel-vaapi-driver/blob/master/README), [Mozilla DRM 정책](https://firefox-admin-docs.mozilla.org/reference/policies/encryptedmediaextensions/), [Debian Marvell 펌웨어 목록](https://packages.debian.org/trixie/all/firmware-libertas/filelist)

모바일 레이아웃에서 앱 창 배치 문제가 생기면 현재 사용자에서 `gsettings set org.gnome.shell force-mobile-layout false`로 화면 크기에 따른 기본 감지를 복원할 수 있다. 이 설정은 로그인 화면과는 독립적이다.
