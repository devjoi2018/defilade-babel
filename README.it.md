<div align="center">

# Defilade Babel

**Aggiunge altre lingue al menu delle opzioni di [Defilade](https://store.steampowered.com/app/5246700/Defilade/).**

[English](README.md) · [Español](README.es.md) · [Português](README.pt_BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · **Italiano** · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [日本語](README.ja.md) · [한국어](README.ko.md)

<img src="docs/options.jpg" alt="Menu delle opzioni di Defilade con l’elenco delle lingue" width="760">

</div>

---

Mod gratuita creata da un fan. Non è ufficiale e non è affiliata a RBGames. Devi possedere il gioco su Steam.

> [!NOTE]
> Le traduzioni sono fatte con l’IA, quindi qualche frase può essere sbagliata o suonare strana. Se trovi una cattiva traduzione o un altro problema, [apri una issue](https://github.com/devjoi2018/defilade-babel/issues/new), se puoi con uno screenshot.

## Lingue

| Lingua | Stato |
| --- | --- |
| Español (Latinoamérica) | Completa |
| Português (Brasil) | Completa |
| Français | Completa |
| Deutsch | Completa |
| Italiano | Completa |
| Polski | Completa |
| Türkçe | Completa |
| Русский | Completa |
| Українська | Completa |
| Tiếng Việt | Completa |
| 日本語 | Completa |
| 한국어 | Completa |

Per chiedere un’altra lingua, apri una [issue](https://github.com/devjoi2018/defilade-babel/issues).

La mod traduce menu, opzioni, wiki, tutorial, avvisi, fumetti e messaggi radio. Le voci restano in inglese, come le immagini della wiki.

## Installazione

1. Chiudi Defilade. Se hai un’altra mod di lingua, disinstallala prima.
2. Scarica `defilade-babel.zip` dall’[ultima versione](https://github.com/devjoi2018/defilade-babel/releases/latest).
3. In Steam, clic destro su **Defilade** → **Gestisci** → **Sfoglia i file locali**. Si apre la cartella del gioco.
4. Estrai lì lo zip. `hid.dll` e la cartella `babel` devono stare accanto a `Defilade.exe`.
5. Avvia il gioco, apri **OPTIONS** e scegli la lingua in alto a destra. Le frecce mostrano le altre lingue.

Non serve installare altro. Il gioco parte in inglese finché non scegli e ricorda la tua scelta.

**Per aggiornare la mod**, chiudi il gioco, estrai il nuovo zip nello stesso posto e accetta di sostituire i file. La mod non si aggiorna mai da sola.

**Per disinstallarla**, chiudi il gioco ed elimina `hid.dll` e la cartella `babel`.

## Compatibilità

- Windows e Defilade **v0.1.277**.
- **Una sola mod di lingua alla volta.** Anche altre mod di traduzione per Defilade possono usare `hid.dll` o modificare lo stesso menu. Disinstallale prima di installare questa e non mescolare i file.
- **Funziona in multigiocatore.** La mod serve solo a te: puoi giocare con amici che non ce l’hanno e la lingua cambia solo per te.
- Dopo un aggiornamento del gioco, i testi nuovi appaiono in inglese. Se cambia il menu delle lingue, quelle aggiunte spariscono finché la mod non viene aggiornata; è pensata perché il gioco continui ad avviarsi normalmente.

## Problemi comuni

**La mia lingua non compare.** Controlla che `hid.dll` sia nella stessa cartella di `Defilade.exe` e non in un’altra. Se il gioco è stato aggiornato da poco, cerca una nuova versione della mod.

**L’antivirus segnala `hid.dll`.** Può succedere con le mod caricate in questo modo: il file non è firmato e il gioco lo apre all’avvio, e a certi antivirus basta per insospettirsi. Tutto ciò che fa è aggiungere le lingue al menu. Non si collega a Internet e non raccoglie dati, e tutto il codice è qui, leggibile da chiunque: comincia da [`loader/hid.c`](loader/hid.c). Se preferisci, puoi [compilarlo tu](README.md#contributing). Non serve disattivare l’antivirus e, se hai ancora dubbi, [chiedi in una issue](https://github.com/devjoi2018/defilade-babel/issues/new) prima di installarla.

**Un testo è in inglese, tagliato o suona strano.** Apri una [issue](https://github.com/devjoi2018/defilade-babel/issues) con uno screenshot.

## Altre informazioni

La mod non modifica i file originali, non si collega a Internet e non raccoglie dati. Come funziona, come contribuire e come compilarla è spiegato nel [README in inglese](README.md#how-it-works).

## Licenza e crediti

Il codice della mod usa la [licenza MIT](LICENSE). Defilade, il suo nome, le immagini e i testi originali appartengono a RBGames e non ne sono coperti. `loader/gdextension_interface.h` proviene da [Godot Engine](https://godotengine.org), anch’esso MIT.
