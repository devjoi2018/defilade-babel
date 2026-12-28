<div align="center">

# Defilade Babel

**Ajoute des langues au menu des options de [Defilade](https://store.steampowered.com/app/5246700/Defilade/).**

[English](README.md) · [Español](README.es.md) · [Português](README.pt_BR.md) · **Français** · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [日本語](README.ja.md) · [한국어](README.ko.md)

<img src="docs/options.jpg" alt="Menu des options de Defilade avec la liste des langues" width="760">

</div>

---

Mod gratuit réalisé par un fan. Il n’est pas officiel et n’est pas affilié à RBGames. Vous devez posséder le jeu sur Steam.

> [!NOTE]
> Les traductions sont faites avec une IA : certaines phrases peuvent être fausses ou sonner bizarrement. Si vous trouvez une mauvaise traduction ou un autre problème, [ouvrez une issue](https://github.com/devjoi2018/defilade-babel/issues/new), avec une capture d’écran si possible.

## Langues

| Langue | État |
| --- | --- |
| Español (Latinoamérica) | Complet |
| Português (Brasil) | Complet |
| Français | Complet |
| Deutsch | Complet |
| Italiano | Complet |
| Polski | Complet |
| Türkçe | Complet |
| Русский | Complet |
| Українська | Complet |
| Tiếng Việt | Complet |
| 日本語 | Complet |
| 한국어 | Complet |

Pour demander une autre langue, ouvrez une [issue](https://github.com/devjoi2018/defilade-babel/issues).

Le mod traduit les menus, les options, le wiki, le tutoriel, les alertes, les bulles et les messages radio. Les voix restent en anglais, tout comme les images du wiki.

## Installation

1. Fermez Defilade. Si vous avez un autre mod de langue, désinstallez-le d’abord.
2. Téléchargez `defilade-babel.zip` depuis la [dernière version](https://github.com/devjoi2018/defilade-babel/releases/latest).
3. Dans Steam, faites un clic droit sur **Defilade** → **Gérer** → **Parcourir les fichiers locaux**. Le dossier du jeu s’ouvre.
4. Extrayez-y le zip. `hid.dll` et le dossier `babel` doivent se trouver à côté de `Defilade.exe`.
5. Lancez le jeu, ouvrez **OPTIONS** et choisissez votre langue en haut à droite. Les flèches affichent les autres langues.

Rien d’autre à installer. Le jeu démarre en anglais tant que vous n’avez pas choisi, puis il retient votre choix.

**Pour mettre à jour le mod**, fermez le jeu, extrayez le nouveau zip au même endroit et acceptez de remplacer les fichiers. Le mod ne se met jamais à jour tout seul.

**Pour le désinstaller**, fermez le jeu et supprimez `hid.dll` et le dossier `babel`.

## Compatibilité

- Windows et Defilade **v0.1.277**.
- **Un seul mod de langue à la fois.** D’autres mods de traduction de Defilade peuvent aussi utiliser `hid.dll` ou modifier le même menu. Désinstallez-les avant d’installer celui-ci et ne mélangez pas leurs fichiers.
- **Fonctionne en multijoueur.** Vous seul avez besoin du mod : vous pouvez jouer avec des amis qui ne l’ont pas, et la langue ne change que pour vous.
- Après une mise à jour du jeu, les nouveaux textes s’affichent en anglais. Si le menu des langues change, les langues ajoutées disparaissent jusqu’à la mise à jour du mod ; il est conçu pour que le jeu continue de démarrer normalement.

## Problèmes fréquents

**Ma langue n’apparaît pas.** Vérifiez que `hid.dll` est dans le même dossier que `Defilade.exe`, et non dans un autre. Si le jeu vient d’être mis à jour, cherchez une nouvelle version du mod.

**Mon antivirus signale `hid.dll`.** Cela peut arriver avec les mods chargés de cette façon : le fichier n’est pas signé et le jeu l’ouvre au démarrage, ce qui suffit à éveiller la méfiance de certains antivirus. Il ne fait qu’ajouter les langues au menu. Il ne se connecte pas à Internet et ne collecte aucune donnée, et tout le code est ici, lisible par tous : commencez par [`loader/hid.c`](loader/hid.c). Si vous préférez, [compilez-le vous-même](README.md#contributing). Inutile de désactiver votre antivirus et, en cas de doute, [posez la question dans une issue](https://github.com/devjoi2018/defilade-babel/issues/new) avant l’installation.

**Un texte est en anglais, coupé ou sonne bizarrement.** Ouvrez une [issue](https://github.com/devjoi2018/defilade-babel/issues) avec une capture d’écran.

## En savoir plus

Le mod ne modifie pas les fichiers d’origine, ne se connecte pas à Internet et ne collecte aucune donnée. Son fonctionnement, la façon de contribuer et la compilation sont décrits dans le [README en anglais](README.md#how-it-works).

## Licence et crédits

Le code du mod est sous [licence MIT](LICENSE). Defilade, son nom, ses images et ses textes d’origine appartiennent à RBGames et ne sont pas couverts par celle-ci. `loader/gdextension_interface.h` provient de [Godot Engine](https://godotengine.org), également MIT.
