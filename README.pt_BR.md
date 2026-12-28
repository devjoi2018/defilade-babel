<div align="center">

# Defilade Babel

**Adiciona mais idiomas ao menu de opções do [Defilade](https://store.steampowered.com/app/5246700/Defilade/).**

[English](README.md) · [Español](README.es.md) · **Português** · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [日本語](README.ja.md) · [한국어](README.ko.md)

<img src="docs/options.jpg" alt="Menu de opções do Defilade com a lista de idiomas" width="760">

</div>

---

Mod gratuito feito por um fã. Não é oficial nem afiliado à RBGames. Você precisa ter o jogo na Steam.

> [!NOTE]
> As traduções são feitas com IA, então alguma frase pode estar errada ou soar estranha. Se encontrar uma tradução ruim ou qualquer outro problema, [abra uma issue](https://github.com/devjoi2018/defilade-babel/issues/new), com uma captura de tela se puder.

## Idiomas

| Idioma | Situação |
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

Para pedir outro idioma, abra uma [issue](https://github.com/devjoi2018/defilade-babel/issues).

O mod traduz menus, opções, wiki, tutorial, avisos, balões de fala e mensagens de rádio. As vozes continuam em inglês, assim como as imagens da wiki.

## Instalação

1. Feche o Defilade. Se tiver outro mod de idioma, desinstale-o primeiro.
2. Baixe `defilade-babel.zip` da [última versão](https://github.com/devjoi2018/defilade-babel/releases/latest).
3. Na Steam, clique com o botão direito em **Defilade** → **Gerenciar** → **Explorar arquivos locais**. A pasta do jogo será aberta.
4. Extraia o zip ali. `hid.dll` e a pasta `babel` devem ficar ao lado de `Defilade.exe`.
5. Abra o jogo, entre em **OPTIONS** e escolha seu idioma no canto superior direito. As setas mostram os demais idiomas.

Não é preciso instalar mais nada. O jogo começa em inglês até você escolher e lembra da sua escolha.

**Para atualizar o mod**, feche o jogo, extraia o zip novo no mesmo lugar e aceite substituir os arquivos. O mod nunca se atualiza sozinho.

**Para desinstalar**, feche o jogo e apague `hid.dll` e a pasta `babel`.

## Compatibilidade

- Windows e Defilade **v0.1.277**.
- **Apenas um mod de idioma por vez.** Outros mods de tradução do Defilade também podem usar `hid.dll` ou alterar o mesmo menu. Desinstale-os antes de instalar este e não misture os arquivos.
- **Funciona no multijogador.** Só você precisa do mod: dá para jogar com amigos que não o têm, e o idioma muda só para você.
- Depois de uma atualização do jogo, os textos novos aparecem em inglês. Se o menu de idiomas do jogo mudar, os idiomas adicionados somem até sair uma nova versão do mod; ele foi feito para que o jogo continue abrindo normalmente.

## Problemas comuns

**Meu idioma não aparece.** Verifique se `hid.dll` está na mesma pasta que `Defilade.exe`, e não dentro de outra. Se o jogo foi atualizado há pouco, procure uma versão nova do mod.

**O antivírus acusa `hid.dll`.** Pode acontecer com mods carregados desta forma: o arquivo não é assinado e o jogo o abre ao iniciar, o que basta para alguns antivírus desconfiarem. Tudo o que ele faz é adicionar os idiomas ao menu. Não se conecta à internet nem coleta dados, e todo o código está aqui para quem quiser ler: comece por [`loader/hid.c`](loader/hid.c). Se preferir, [compile você mesmo](README.md#contributing). Não é preciso desativar o antivírus e, se ainda tiver dúvidas, [pergunte em uma issue](https://github.com/devjoi2018/defilade-babel/issues/new) antes de instalar.

**Um texto aparece em inglês, cortado ou soa estranho.** Abra uma [issue](https://github.com/devjoi2018/defilade-babel/issues) com uma captura de tela.

## Mais informações

O mod não altera os arquivos originais, não se conecta à internet e não coleta dados. Como funciona, como contribuir e como compilar está no [README em inglês](README.md#how-it-works).

## Licença e créditos

O código do mod usa a [licença MIT](LICENSE). Defilade, seu nome, suas imagens e seus textos originais pertencem à RBGames e não são cobertos por ela. `loader/gdextension_interface.h` é do [Godot Engine](https://godotengine.org), também MIT.
