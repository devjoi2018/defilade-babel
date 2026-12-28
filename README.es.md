<div align="center">

# Defilade Babel

**Agrega más idiomas al menú de opciones de [Defilade](https://store.steampowered.com/app/5246700/Defilade/).**

[English](README.md) · **Español** · [Português](README.pt_BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [日本語](README.ja.md) · [한국어](README.ko.md)

<img src="docs/options.jpg" alt="Menú de opciones de Defilade en español, con ESPAÑOL en la lista de idiomas" width="760">

</div>

---

Mod gratuito hecho por un fan. No es oficial y no está afiliado a RBGames. Necesitas tener el juego en Steam.

> [!NOTE]
> Las traducciones están hechas con IA, así que alguna frase puede estar mal o sonar rara. Si encuentras una mala traducción o cualquier otro problema, [abre un issue](https://github.com/devjoi2018/defilade-babel/issues/new), con una captura si puedes.

## Idiomas

| Idioma | Estado |
| --- | --- |
| Español (Latinoamérica) | Completo |
| Português (Brasil) | Completo |
| Français | Completo |
| Deutsch | Completo |
| Italiano | Completo |
| Polski | Completo |
| Türkçe | Completo |
| Русский | Completo |
| Українська | Completo |
| Tiếng Việt | Completo |
| 日本語 | Completo |
| 한국어 | Completo |

Para pedir otro, abre un [issue](https://github.com/devjoi2018/defilade-babel/issues).

El mod traduce menús, opciones, wiki, tutorial, avisos, globos de diálogo y mensajes de radio. Las voces siguen en inglés, igual que las imágenes de la wiki. En español también se quedan en inglés los términos que en Latinoamérica se dicen así, como HQ, FOB, sniper o ping.

## Instalación

1. Cierra Defilade. Si tienes otro mod de idioma, desinstálalo primero.
2. Descarga `defilade-babel.zip` de la [última versión](https://github.com/devjoi2018/defilade-babel/releases/latest).
3. En Steam, haz clic derecho en **Defilade** → **Administrar** → **Ver archivos locales**. Se abre la carpeta del juego.
4. Extrae ahí el contenido del zip. `hid.dll` y la carpeta `babel` deben quedar junto a `Defilade.exe`.
5. Abre el juego, entra a **OPTIONS** y elige tu idioma arriba a la derecha. Las flechas muestran los demás idiomas.

No hay que instalar nada más. El juego inicia en inglés hasta que elijas, y recuerda tu elección.

**Para actualizar el mod**, cierra el juego, extrae el zip nuevo en el mismo lugar y acepta reemplazar los archivos. El mod nunca se actualiza solo.

**Para desinstalarlo**, cierra el juego y borra `hid.dll` y la carpeta `babel`.

## Compatibilidad

- Windows y Defilade **v0.1.277**.
- **Un solo mod de idioma a la vez.** Otros mods de traducción de Defilade también pueden usar `hid.dll` o cambiar el mismo menú. Desinstálalos antes de instalar este y no mezcles sus archivos.
- **Funciona en multijugador.** Solo tú necesitas el mod: puedes jugar con amigos que no lo tengan, y el idioma cambia solo para ti.
- Si el juego se actualiza, los textos nuevos salen en inglés. Si cambia su menú de idiomas, los idiomas agregados desaparecen hasta que haya una versión nueva del mod; está hecho para que el juego siga abriendo normal.

## Problemas frecuentes

**No aparece mi idioma.** Revisa que `hid.dll` esté en la misma carpeta que `Defilade.exe`, y no dentro de otra. Si el juego se actualizó hace poco, busca una versión nueva del mod.

**El antivirus marca `hid.dll`.** Puede pasar con los mods que se cargan de esta forma: el archivo no tiene firma y el juego lo abre al arrancar, y eso basta para que algunos antivirus desconfíen. Lo único que hace es agregar los idiomas al menú. No se conecta a internet ni recoge datos, y todo el código está aquí para que cualquiera lo lea: empieza por [`loader/hid.c`](loader/hid.c). Si lo prefieres, puedes [compilarlo tú](README.md#contributing) en lugar de usar el del zip. No hace falta que desactives tu antivirus y, si te queda alguna duda, [pregunta en un issue](https://github.com/devjoi2018/defilade-babel/issues/new) antes de instalarlo.

**Un texto sale en inglés, cortado o suena raro.** Abre un [issue](https://github.com/devjoi2018/defilade-babel/issues) con una captura.

## Más información

El mod no modifica los archivos originales, no se conecta a internet y no recoge datos. Cómo funciona, cómo colaborar y cómo compilarlo está en el [README en inglés](README.md#how-it-works).

## Licencia y créditos

El código del mod usa la [licencia MIT](LICENSE). Defilade, su nombre, sus imágenes y sus textos originales pertenecen a RBGames y no están cubiertos por ella. `loader/gdextension_interface.h` es de [Godot Engine](https://godotengine.org), también MIT.
