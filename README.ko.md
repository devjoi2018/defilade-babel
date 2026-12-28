<div align="center">

# Defilade Babel

**[Defilade](https://store.steampowered.com/app/5246700/Defilade/) 옵션 메뉴에 언어를 추가합니다.**

[English](README.md) · [Español](README.es.md) · [Português](README.pt_BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [日本語](README.ja.md) · **한국어**

<img src="docs/options.jpg" alt="언어 목록이 표시된 Defilade 옵션 메뉴" width="760">

</div>

---

팬이 만든 무료 모드입니다. 비공식이며 RBGames와 관련이 없습니다. Steam에서 게임을 보유하고 있어야 합니다.

> [!NOTE]
> 번역은 AI로 만들었기 때문에 틀리거나 어색한 문장이 있을 수 있습니다. 잘못된 번역이나 다른 문제를 발견하면 가능하면 스크린샷과 함께 [issue를 열어 주세요](https://github.com/devjoi2018/defilade-babel/issues/new).

## 언어

| 언어 | 상태 |
| --- | --- |
| Español (Latinoamérica) | 완료 |
| Português (Brasil) | 완료 |
| Français | 완료 |
| Deutsch | 완료 |
| Italiano | 완료 |
| Polski | 완료 |
| Türkçe | 완료 |
| Русский | 완료 |
| Українська | 완료 |
| Tiếng Việt | 완료 |
| 日本語 | 완료 |
| 한국어 | 완료 |

다른 언어를 요청하려면 [issue](https://github.com/devjoi2018/defilade-babel/issues)를 열어 주세요.

메뉴, 옵션, 위키, 튜토리얼, 알림, 말풍선, 무전 메시지를 번역합니다. 음성과 위키 속 이미지는 영어로 유지됩니다.

## 설치

1. Defilade를 종료합니다. 다른 언어 모드가 있으면 먼저 제거하세요.
2. [최신 릴리스](https://github.com/devjoi2018/defilade-babel/releases/latest)에서 `defilade-babel.zip`을 내려받습니다.
3. Steam에서 **Defilade**를 우클릭 → **관리** → **로컬 파일 보기**를 선택하면 게임 폴더가 열립니다.
4. 그곳에 zip을 풉니다. `hid.dll`과 `babel` 폴더가 `Defilade.exe`와 같은 위치에 있어야 합니다.
5. 게임을 실행하고 **OPTIONS**에서 오른쪽 위의 언어를 고릅니다. 화살표를 누르면 다른 언어가 보입니다.

더 설치할 것은 없습니다. 언어를 고르기 전까지는 영어로 시작하며, 선택한 언어는 기억됩니다.

**모드를 업데이트하려면** 게임을 종료하고 새 zip을 같은 곳에 풀어 파일을 덮어쓰세요. 모드가 스스로 업데이트되는 일은 없습니다.

**제거하려면** 게임을 종료하고 `hid.dll`과 `babel` 폴더를 삭제하세요.

## 호환성

- Windows 및 Defilade **v0.1.277**.
- **언어 모드는 한 번에 하나만 사용하세요.** 다른 Defilade 번역 모드도 `hid.dll`을 쓰거나 같은 메뉴를 바꿀 수 있습니다. 설치 전에 제거하고 파일을 섞지 마세요.
- **멀티플레이에서 작동합니다.** 모드는 본인만 있으면 됩니다. 모드가 없는 친구와도 함께 플레이할 수 있고, 언어는 본인 화면에서만 바뀝니다.
- 게임이 업데이트되면 새 문구는 영어로 표시됩니다. 언어 메뉴가 바뀌면 모드가 업데이트될 때까지 추가된 언어가 사라지지만, 게임은 정상적으로 실행되도록 만들었습니다.

## 자주 겪는 문제

**제 언어가 보이지 않습니다.** `hid.dll`이 다른 폴더 안이 아니라 `Defilade.exe`와 같은 폴더에 있는지 확인하세요. 최근 게임이 업데이트되었다면 새 버전의 모드를 찾아보세요.

**백신이 `hid.dll`을 탐지합니다.** 이런 방식으로 불러오는 모드에서 생길 수 있습니다. 파일에 서명이 없고 게임이 시작할 때 열기 때문에 일부 백신은 그것만으로도 의심합니다. 이 파일이 하는 일은 메뉴에 언어를 추가하는 것뿐입니다. 인터넷에 연결하지 않고 데이터를 수집하지 않으며, 모든 코드가 공개되어 있습니다. [`loader/hid.c`](loader/hid.c)부터 살펴보세요. 원한다면 [직접 빌드](README.md#contributing)할 수도 있습니다. 백신을 끌 필요는 없으며, 그래도 걱정된다면 설치하기 전에 [issue로 질문](https://github.com/devjoi2018/defilade-babel/issues/new)해 주세요.

**문구가 영어로 나오거나, 잘리거나, 어색합니다.** 스크린샷과 함께 [issue](https://github.com/devjoi2018/defilade-babel/issues)를 열어 주세요.

## 추가 정보

이 모드는 원본 파일을 수정하지 않고, 인터넷에 연결하지 않으며, 데이터를 수집하지 않습니다. 작동 방식, 기여 방법, 빌드 방법은 [영어 README](README.md#how-it-works)에 있습니다.

## 라이선스 및 출처

모드 코드는 [MIT 라이선스](LICENSE)를 따릅니다. Defilade의 이름, 이미지, 원문은 RBGames의 소유이며 이 라이선스에 포함되지 않습니다. `loader/gdextension_interface.h`는 [Godot Engine](https://godotengine.org)에서 가져왔으며 역시 MIT입니다.
