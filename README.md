<div align="center">

# Defilade Babel

**Adds more languages to the options menu of [Defilade](https://store.steampowered.com/app/5246700/Defilade/).**

**English** · [Español](README.es.md) · [Português](README.pt_BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [日本語](README.ja.md) · [한국어](README.ko.md)

[![License: MIT](https://img.shields.io/badge/License-MIT-3949D6.svg)](LICENSE)
[![Defilade v0.1.277](https://img.shields.io/badge/Defilade-v0.1.277-FF6B4F.svg)](#compatibility)
[![Latest release](https://img.shields.io/github/v/release/devjoi2018/defilade-babel?label=download&color=2E8B57)](https://github.com/devjoi2018/defilade-babel/releases/latest)

<img src="docs/options.jpg" alt="Defilade options menu in Spanish, with ESPAÑOL in the language list" width="760">

</div>

---

A free fan-made mod. It is unofficial and not affiliated with RBGames. You need to own the game on Steam.

> [!NOTE]
> The translations are made with AI, so some lines may be wrong or sound odd. If you find a bad translation or any other problem, [open an issue](https://github.com/devjoi2018/defilade-babel/issues/new), with a screenshot if you can.

## Languages

| Language | Status |
| --- | --- |
| Español (Latinoamérica) | Complete |
| Português (Brasil) | Complete |
| Français | Complete |
| Deutsch | Complete |
| Italiano | Complete |
| Polski | Complete |
| Türkçe | Complete |
| Русский | Complete |
| Українська | Complete |
| Tiếng Việt | Complete |
| 日本語 | Complete |
| 한국어 | Complete |

To ask for another one, open an [issue](https://github.com/devjoi2018/defilade-babel/issues).

The mod translates menus, options, wiki, tutorial, alerts, speech bubbles and radio messages. Voices stay in English, and so do the pictures inside the wiki.

<img src="docs/tutorial.jpg" alt="Defilade tutorial in Spanish" width="760">

## Installation

1. Close Defilade. If you have another language mod, uninstall it first.
2. Download `defilade-babel.zip` from the [latest release](https://github.com/devjoi2018/defilade-babel/releases/latest).
3. In Steam, right-click **Defilade** → **Manage** → **Browse local files**. The game folder opens.
4. Extract the zip there. `hid.dll` and the `babel` folder must sit next to `Defilade.exe`.
5. Open the game, go to **OPTIONS** and pick your language at the top right. The arrows show the other languages.

There is nothing else to install. The game starts in English until you choose, and remembers your choice.

**To update the mod**, close the game, extract the new zip in the same place and accept replacing the files. The mod never updates itself.

**To uninstall**, close the game and delete `hid.dll` and the `babel` folder.

## Compatibility

- Windows and Defilade **v0.1.277**.
- **Only one language mod at a time.** Other translation mods for Defilade may also use `hid.dll` or change the same menu. Uninstall them before installing this one, and never mix their files.
- **It works in multiplayer.** Only you need the mod: you can join friends who play without it, and it changes the language only for you.
- After a game update, new text shows in English. If the game's language menu changes, the added languages disappear until the mod is updated; the game is designed to keep starting normally.

## Troubleshooting

**My language is not listed.** Check that `hid.dll` is in the same folder as `Defilade.exe`, not inside another folder. If the game was updated recently, look for a new version of the mod.

**My antivirus flags `hid.dll`.** This can happen with mods that load this way: the file is unsigned and the game opens it at startup, which is enough for some antivirus programs to be wary. All it does is add the languages to the menu. It does not connect to the internet or collect data, and the full code is here for anyone to read: start with [`loader/hid.c`](loader/hid.c). If you prefer, you can [build it yourself](#contributing) instead of using the one in the zip. There is no need to turn off your antivirus, and if you are still unsure, [ask in an issue](https://github.com/devjoi2018/defilade-babel/issues/new) before installing.

**Some text is in English, cut off or sounds odd.** Open an [issue](https://github.com/devjoi2018/defilade-babel/issues) with a screenshot.

## How it works

- `hid.dll` stands in for the Windows file of the same name, forwards all its functions and has the game load `babel/main.gd`.
- `main.gd` adds every file in `babel/languages` to the game's language list. On the first launch, and after each update of the game or the mod, it finds the text in your copy of the game and adapts a few of its scripts. The result is saved in `babel/generated`, so later launches skip that work.
- The game itself applies and saves the language.

The mod does not change the original files, connect to the internet, collect data or update itself. This repository contains no game scripts and no original dialogue: only the translations, a fingerprint that identifies each line, and the list of changes (`patches.json`).

## Contributing

Each language is one file in [`babel/languages`](babel/languages). To fix a translation, search for the line as you see it in the game and:

- Change only the translation. The code on its left is the fingerprint of the original line.
- Keep marks such as `%s`, `%d` or `{LEADER}`, in the same order.
- Keep it short and natural, so it fits on screen.

<details>
<summary><b>Building hid.dll</b></summary>

With Visual Studio 2022 and its C++ tools, run `loader\build.bat`. Copy the resulting `loader\hid.dll` next to `Defilade.exe`.

</details>

## License and credits

- The mod's code is under the [MIT license](LICENSE).
- Defilade, its name, images and original text belong to RBGames and are not covered by it.
- `loader/gdextension_interface.h` comes from [Godot Engine](https://godotengine.org), also MIT.
