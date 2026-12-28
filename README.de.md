<div align="center">

# Defilade Babel

**Fügt dem Optionsmenü von [Defilade](https://store.steampowered.com/app/5246700/Defilade/) weitere Sprachen hinzu.**

[English](README.md) · [Español](README.es.md) · [Português](README.pt_BR.md) · [Français](README.fr.md) · **Deutsch** · [Italiano](README.it.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [日本語](README.ja.md) · [한국어](README.ko.md)

<img src="docs/options.jpg" alt="Optionsmenü von Defilade mit der Sprachliste" width="760">

</div>

---

Kostenlose Fan-Mod. Sie ist inoffiziell und steht in keiner Verbindung zu RBGames. Du musst das Spiel auf Steam besitzen.

> [!NOTE]
> Die Übersetzungen sind mit KI erstellt, daher können einzelne Sätze falsch sein oder seltsam klingen. Wenn du eine schlechte Übersetzung oder ein anderes Problem findest, [öffne ein Issue](https://github.com/devjoi2018/defilade-babel/issues/new), möglichst mit Screenshot.

## Sprachen

| Sprache | Stand |
| --- | --- |
| Español (Latinoamérica) | Vollständig |
| Português (Brasil) | Vollständig |
| Français | Vollständig |
| Deutsch | Vollständig |
| Italiano | Vollständig |
| Polski | Vollständig |
| Türkçe | Vollständig |
| Русский | Vollständig |
| Українська | Vollständig |
| Tiếng Việt | Vollständig |
| 日本語 | Vollständig |
| 한국어 | Vollständig |

Wünschst du dir eine weitere Sprache, öffne ein [Issue](https://github.com/devjoi2018/defilade-babel/issues).

Die Mod übersetzt Menüs, Optionen, Wiki, Tutorial, Meldungen, Sprechblasen und Funksprüche. Die Stimmen bleiben englisch, ebenso die Bilder im Wiki.

## Installation

1. Schließe Defilade. Falls du eine andere Sprachmod hast, deinstalliere sie zuerst.
2. Lade `defilade-babel.zip` aus der [neuesten Version](https://github.com/devjoi2018/defilade-babel/releases/latest) herunter.
3. Klicke in Steam mit der rechten Maustaste auf **Defilade** → **Verwalten** → **Lokale Dateien durchsuchen**. Der Spielordner öffnet sich.
4. Entpacke die Zip-Datei dort. `hid.dll` und der Ordner `babel` müssen neben `Defilade.exe` liegen.
5. Starte das Spiel, öffne **OPTIONS** und wähle oben rechts deine Sprache. Die Pfeile zeigen die weiteren Sprachen.

Mehr musst du nicht installieren. Das Spiel startet auf Englisch, bis du wählst, und merkt sich deine Wahl.

**Zum Aktualisieren** schließe das Spiel, entpacke die neue Zip-Datei an derselben Stelle und bestätige das Ersetzen der Dateien. Die Mod aktualisiert sich nie von selbst.

**Zum Deinstallieren** schließe das Spiel und lösche `hid.dll` und den Ordner `babel`.

## Kompatibilität

- Windows und Defilade **v0.1.277**.
- **Immer nur eine Sprachmod.** Andere Übersetzungsmods für Defilade können ebenfalls `hid.dll` verwenden oder dasselbe Menü ändern. Deinstalliere sie vorher und vermische die Dateien nicht.
- **Funktioniert im Mehrspielermodus.** Nur du brauchst die Mod: Du kannst mit Freunden spielen, die sie nicht haben, und die Sprache ändert sich nur bei dir.
- Nach einem Spielupdate erscheinen neue Texte auf Englisch. Ändert sich das Sprachmenü des Spiels, verschwinden die hinzugefügten Sprachen, bis die Mod aktualisiert wird; sie ist so gebaut, dass das Spiel weiterhin normal startet.

## Häufige Probleme

**Meine Sprache fehlt.** Prüfe, ob `hid.dll` im selben Ordner wie `Defilade.exe` liegt und nicht in einem anderen. Wurde das Spiel kürzlich aktualisiert, suche nach einer neuen Version der Mod.

**Mein Virenscanner meldet `hid.dll`.** Das kann bei Mods vorkommen, die so geladen werden: Die Datei ist nicht signiert und das Spiel öffnet sie beim Start, was manchen Virenscannern schon reicht. Sie fügt lediglich die Sprachen zum Menü hinzu. Sie verbindet sich nicht mit dem Internet und sammelt keine Daten, und der gesamte Code ist hier für alle lesbar: Fang mit [`loader/hid.c`](loader/hid.c) an. Du kannst die Datei auch [selbst kompilieren](README.md#contributing). Du musst deinen Virenscanner nicht abschalten, und wenn du unsicher bist, [frag vor der Installation in einem Issue](https://github.com/devjoi2018/defilade-babel/issues/new).

**Ein Text ist englisch, abgeschnitten oder klingt seltsam.** Öffne ein [Issue](https://github.com/devjoi2018/defilade-babel/issues) mit Screenshot.

## Weitere Informationen

Die Mod ändert keine Originaldateien, verbindet sich nicht mit dem Internet und sammelt keine Daten. Wie sie funktioniert, wie du mithelfen und sie kompilieren kannst, steht in der [englischen README](README.md#how-it-works).

## Lizenz und Credits

Der Code der Mod steht unter der [MIT-Lizenz](LICENSE). Defilade, sein Name, seine Bilder und Originaltexte gehören RBGames und fallen nicht darunter. `loader/gdextension_interface.h` stammt von der [Godot Engine](https://godotengine.org), ebenfalls MIT.
