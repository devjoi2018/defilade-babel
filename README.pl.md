<div align="center">

# Defilade Babel

**Dodaje kolejne języki do menu opcji gry [Defilade](https://store.steampowered.com/app/5246700/Defilade/).**

[English](README.md) · [Español](README.es.md) · [Português](README.pt_BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · **Polski** · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [日本語](README.ja.md) · [한국어](README.ko.md)

<img src="docs/options.jpg" alt="Menu opcji Defilade z listą języków" width="760">

</div>

---

Darmowy mod stworzony przez fana. Jest nieoficjalny i niepowiązany z RBGames. Musisz mieć grę na Steamie.

> [!NOTE]
> Tłumaczenia powstały z pomocą AI, więc niektóre zdania mogą być błędne lub brzmieć dziwnie. Jeśli znajdziesz złe tłumaczenie albo inny problem, [otwórz zgłoszenie](https://github.com/devjoi2018/defilade-babel/issues/new), najlepiej ze zrzutem ekranu.

## Języki

| Język | Stan |
| --- | --- |
| Español (Latinoamérica) | Pełny |
| Português (Brasil) | Pełny |
| Français | Pełny |
| Deutsch | Pełny |
| Italiano | Pełny |
| Polski | Pełny |
| Türkçe | Pełny |
| Русский | Pełny |
| Українська | Pełny |
| Tiếng Việt | Pełny |
| 日本語 | Pełny |
| 한국어 | Pełny |

Aby poprosić o inny język, otwórz [zgłoszenie](https://github.com/devjoi2018/defilade-babel/issues).

Mod tłumaczy menu, opcje, wiki, samouczek, komunikaty, dymki i meldunki radiowe. Głosy pozostają po angielsku, podobnie jak obrazy w wiki.

## Instalacja

1. Zamknij Defilade. Jeśli masz inny mod językowy, najpierw go odinstaluj.
2. Pobierz `defilade-babel.zip` z [najnowszego wydania](https://github.com/devjoi2018/defilade-babel/releases/latest).
3. W Steamie kliknij prawym przyciskiem **Defilade** → **Zarządzaj** → **Przeglądaj pliki lokalne**. Otworzy się folder gry.
4. Rozpakuj tam plik zip. `hid.dll` i folder `babel` muszą leżeć obok `Defilade.exe`.
5. Uruchom grę, wejdź w **OPTIONS** i wybierz język w prawym górnym rogu. Strzałki pokazują pozostałe języki.

Nic więcej nie trzeba instalować. Gra uruchamia się po angielsku, dopóki nie wybierzesz języka, i zapamiętuje wybór.

**Aby zaktualizować mod**, zamknij grę, rozpakuj nowy zip w tym samym miejscu i zgódź się na zastąpienie plików. Mod nigdy nie aktualizuje się sam.

**Aby odinstalować**, zamknij grę i usuń `hid.dll` oraz folder `babel`.

## Zgodność

- Windows i Defilade **v0.1.277**.
- **Tylko jeden mod językowy naraz.** Inne mody tłumaczące Defilade też mogą używać `hid.dll` lub zmieniać to samo menu. Odinstaluj je przed instalacją tego i nie mieszaj ich plików.
- **Działa w trybie wieloosobowym.** Mod jest potrzebny tylko tobie: możesz grać ze znajomymi, którzy go nie mają, a język zmienia się tylko u ciebie.
- Po aktualizacji gry nowe teksty pojawiają się po angielsku. Jeśli zmieni się menu języków, dodane języki znikną do czasu aktualizacji moda; został zrobiony tak, by gra nadal uruchamiała się normalnie.

## Częste problemy

**Nie ma mojego języka.** Sprawdź, czy `hid.dll` jest w tym samym folderze co `Defilade.exe`, a nie w innym. Jeśli gra była niedawno aktualizowana, poszukaj nowej wersji moda.

**Antywirus zgłasza `hid.dll`.** Zdarza się to przy modach ładowanych w ten sposób: plik nie jest podpisany, a gra otwiera go przy starcie, co niektórym antywirusom wystarcza do podejrzeń. Jedyne, co robi, to dodaje języki do menu. Nie łączy się z internetem i nie zbiera danych, a cały kod jest tutaj do wglądu: zacznij od [`loader/hid.c`](loader/hid.c). Jeśli wolisz, [skompiluj go samodzielnie](README.md#contributing). Nie musisz wyłączać antywirusa, a w razie wątpliwości [zapytaj w zgłoszeniu](https://github.com/devjoi2018/defilade-babel/issues/new) przed instalacją.

**Tekst jest po angielsku, ucięty lub brzmi dziwnie.** Otwórz [zgłoszenie](https://github.com/devjoi2018/defilade-babel/issues) ze zrzutem ekranu.

## Więcej informacji

Mod nie zmienia oryginalnych plików, nie łączy się z internetem i nie zbiera danych. Jak działa, jak pomóc i jak go skompilować, opisuje [angielskie README](README.md#how-it-works).

## Licencja i autorzy

Kod moda jest na [licencji MIT](LICENSE). Defilade, jego nazwa, obrazy i oryginalne teksty należą do RBGames i nie są nią objęte. `loader/gdextension_interface.h` pochodzi z [Godot Engine](https://godotengine.org), również MIT.
