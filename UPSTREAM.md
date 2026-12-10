# 소스와 라이선스

2026-12-10 기준 Debian 13 amd64 공식 APT 인덱스와 Nura 빌드 정의를 대조했다.

| 구성 요소 | Debian Trixie 소스 | Nura 패키징의 GNOME 태그 | GNOME 기준 커밋 → Mobile 커밋 |
| --- | --- | --- | --- |
| GNOME Shell | `48.7-0+deb13u2` | `gnome-48-mobile`, `48.mobile.0`, APK `48.0-r13` | `a2ffd14a35d3e926dcc86c06ea6d04c57ed5c1a3` → `cf9bd6b53932335bbbf413b6d2db7ae74e9e7688` |
| Mutter | `48.7-0+deb13u1` | `gnome-48-mobile`, `48.mobile.0`, APK `48.0-r5` | `3af3738795f6e3a37b77c3e0b64b1e671709a3aa` → `7cb1e9bc53bd98532bd9a9d00ddcb613cd3774af` |
| Settings Daemon | `48.1-1` | `gnome-48-mobile`, `48.mobile.0`, APK `48.0-r6` | `02fd515dd202051e096d76f021b5134a198d6230` → `7dbef7eb2f73b6d838c37bcc1354ae1f629943d8` |

- [Debian Shell 소스와 바이너리](https://packages.debian.org/trixie/gnome-shell), [Debian Mutter 소스와 바이너리](https://packages.debian.org/trixie/mutter), [Debian Settings Daemon 소스와 바이너리](https://packages.debian.org/trixie/gnome-settings-daemon)
- [GNOME Shell Mobile 고정 태그](https://gitlab.gnome.org/verdre/gnome-shell-mobile/-/tree/48.mobile.0), [Mutter Mobile 고정 태그](https://gitlab.gnome.org/verdre/mutter-mobile/-/tree/48.mobile.0), [Settings Daemon Mobile 고정 태그](https://gitlab.gnome.org/verdre/gnome-settings-daemon-mobile/-/tree/48.mobile.0)
- [Nura Shell APKBUILD](https://gitlab.postmarketos.org/postmarketOS/pmaports/-/blob/cea66d711e3080c45ca9038eb977542e1c31f794/temp/gnome-shell-mobile/APKBUILD), [Nura Mutter APKBUILD](https://gitlab.postmarketos.org/postmarketOS/pmaports/-/blob/7cf3996f2221482efff559ff986473aba5ca8296/temp/mutter-mobile/APKBUILD), [Nura Settings Daemon APKBUILD](https://gitlab.postmarketos.org/postmarketOS/pmaports/-/blob/729c25098832ecf35c2929c279d03248f27e428b/temp/gnome-settings-daemon-mobile/APKBUILD)

Mutter 48의 Debian 런타임은 `libmutter-16-0`과 `gir1.2-mutter-16`이며, 빌드 헤더는 `libmutter-16-dev`다. GNOME Shell이 사용하는 Mobile API는 ABI 번호 16 안에 추가되므로, 이 프로젝트는 Shell 패키지가 같은 빌드의 Mutter 라이브러리와 GIR을 요구하도록 설정한다. Nura의 amd64 APK는 musl로 빌드되며 최근 pmaports 정의는 GJS 1.85.90 이상을 사용한다. 이 빌드는 Debian glibc, GJS `1.82.3-1`, libdisplay-info `0.2.0-2`를 사용한다. GJS 및 libdisplay-info 차이는 Debian Meson 설정과 기존 의존성으로 처리한다. Nura의 libgnome-volume-control 고정 커밋은 `47c47a423ff2f55bb038d92517e4782cf051496a`이며, 포트는 Debian 48.7 소스에 포함된 `5f9768a2eac29c1ed56f1fbb449a77a3523683b6`을 유지한다. Mutter의 gvdb는 두 패키징 모두 `b54bc5da25127ef416858a3ad92e57159ff565b3`을 가리킨다.

Shell과 Mutter의 Debian orig tar 및 Debian quilt 스택 위에 Mobile 변경분을 올린다. 로그인과 잠금, logind 호출, 전력 관리의 연결 관계를 유지하기 위해 Debian GDM용 Shell 코드와 Settings Daemon을 함께 사용한다. Nura Settings Daemon 포크의 차이는 Shell로 옮긴 절전·전원 버튼 처리에 맞추는 변경이다. 모바일 레이아웃, 터치 제스처, 가상 키보드, 자동 회전 관련 변경은 Shell·Mutter 포트에 포함한다. GDM 로그인 순서를 수정한 Debian Shell 패치와 Mutter의 터치 처리 패치는 Debian quilt 시리즈에 남아 있다. 새 Debian 소스 버전이 감지되면 빌드를 멈추고 기반을 갱신하도록 한다.

두 Mobile 포크의 프로젝트 라이선스는 GPL-2.0-or-later다. upstream 포함 파일에는 각자의 별도 라이선스가 적용되며 Debian 저작권 파일과 원본 파일 머리말을 따른다. Settings Daemon Alpine 정의에는 GPL-2.0-only 및 LGPL-2.1-only가 명시돼 있다. `COPYING`과 `notices/`에 원문 라이선스 및 저작자 이력을 보관했다. Debian이 배포하는 펌웨어는 해당 펌웨어 패키지의 라이선스를 따르며 Widevine CDM은 ISO 구성에서 제외된다.

## 확인한 Mobile 아카이브 SHA512

| 아카이브 | SHA512 |
| --- | --- |
| `gnome-shell-mobile-48.mobile.0.tar.gz` | `01a4beb195f48a7ce00a50453695ccc10c7a00fcda81428bf1bb07aacef70a14ffed8124faa50ac98d601d4d43f291c2cd48835bdb79d5e8e751677d877a6953` |
| `mutter-mobile-48.mobile.0.tar.gz` | `c1aef60e14662b373ddeab88d7b49f153165ab2bfb63906aeb64f6de9d224ed3d4c9c5b3cd8a7b12ba29b8de8a5b9fa738dfa681e83cd51e7a33d0695b6410f2` |
| `gnome-settings-daemon-mobile-48.mobile.0.tar.gz` | `a09224513481df755e8461bdedb4c3a933a840c67ae9cd1efbb0bf42f0b7eb711d8d963d32c8e010491ac5e881c1152296c0c0d2454876e0048fe3e9af1be1e4` |

`sources.lock`의 세 SHA256 필드는 각 Debian `.dsc`, orig tar, Debian tar 순서다. 저장소 `Sources`의 SHA256과 대조한다.
