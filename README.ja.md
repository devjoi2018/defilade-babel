<div align="center">

# Defilade Babel

**[Defilade](https://store.steampowered.com/app/5246700/Defilade/) のオプションメニューに言語を追加します。**

[English](README.md) · [Español](README.es.md) · [Português](README.pt_BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · **日本語** · [한국어](README.ko.md)

<img src="docs/options.jpg" alt="言語リストが表示された Defilade のオプションメニュー" width="760">

</div>

---

ファンが作った無料の Mod です。非公式であり、RBGames とは関係ありません。Steam でゲームを所有している必要があります。

> [!NOTE]
> 翻訳は AI で作成しているため、誤りや不自然な文があるかもしれません。おかしな翻訳やその他の問題を見つけたら、できればスクリーンショットを添えて [issue を作成](https://github.com/devjoi2018/defilade-babel/issues/new)してください。

## 言語

| 言語 | 状態 |
| --- | --- |
| Español (Latinoamérica) | 完了 |
| Português (Brasil) | 完了 |
| Français | 完了 |
| Deutsch | 完了 |
| Italiano | 完了 |
| Polski | 完了 |
| Türkçe | 完了 |
| Русский | 完了 |
| Українська | 完了 |
| Tiếng Việt | 完了 |
| 日本語 | 完了 |
| 한국어 | 完了 |

他の言語の要望は [issue](https://github.com/devjoi2018/defilade-babel/issues) へどうぞ。

メニュー、オプション、Wiki、チュートリアル、通知、吹き出し、無線メッセージを翻訳します。音声と Wiki 内の画像は英語のままです。

## インストール

1. Defilade を終了します。他の言語 Mod がある場合は先に削除してください。
2. [最新リリース](https://github.com/devjoi2018/defilade-babel/releases/latest)から `defilade-babel.zip` をダウンロードします。
3. Steam で **Defilade** を右クリック → **管理** → **ローカルファイルを閲覧** を選ぶと、ゲームのフォルダーが開きます。
4. そこに zip を展開します。`hid.dll` と `babel` フォルダーが `Defilade.exe` と同じ場所にある状態にしてください。
5. ゲームを起動して **OPTIONS** を開き、右上で言語を選びます。矢印で他の言語を表示できます。

他に入れるものはありません。言語を選ぶまでは英語で起動し、選んだ言語は記憶されます。

**Mod を更新するには**、ゲームを終了し、新しい zip を同じ場所に展開してファイルの置き換えを許可します。Mod が自動で更新されることはありません。

**アンインストールするには**、ゲームを終了し、`hid.dll` と `babel` フォルダーを削除します。

## 互換性

- Windows と Defilade **v0.1.277**。
- **言語 Mod は一度に一つだけ。** Defilade の他の翻訳 Mod も `hid.dll` を使ったり同じメニューを変更したりすることがあります。導入前に削除し、ファイルを混ぜないでください。
- **マルチプレイで動作します。** Mod が必要なのは自分だけです。Mod を入れていないフレンドとも遊べ、言語が変わるのは自分の画面だけです。
- ゲームの更新後、新しい文章は英語で表示されます。言語メニューが変わった場合、Mod が更新されるまで追加言語は表示されません。その場合もゲームは通常どおり起動するように作られています。

## よくある問題

**自分の言語が出てこない。** `hid.dll` が別のフォルダーの中ではなく、`Defilade.exe` と同じフォルダーにあるか確認してください。最近ゲームが更新された場合は、Mod の新しいバージョンを探してください。

**ウイルス対策ソフトが `hid.dll` を検出する。** この方式で読み込まれる Mod では起こることがあります。ファイルに署名がなく、ゲームが起動時に開くため、それだけで警戒するソフトもあります。このファイルが行うのは、メニューに言語を加えることだけです。インターネットに接続せず、データも収集しません。コードはすべてここで公開しているので、まず [`loader/hid.c`](loader/hid.c) をご覧ください。[自分でビルド](README.md#contributing)することもできます。ウイルス対策ソフトを無効にする必要はありません。不安が残る場合は、導入前に [issue で質問](https://github.com/devjoi2018/defilade-babel/issues/new)してください。

**文章が英語のまま、途切れている、不自然。** スクリーンショットを添えて [issue](https://github.com/devjoi2018/defilade-babel/issues) を作成してください。

## 詳しい情報

この Mod は元のファイルを変更せず、インターネットに接続せず、データを収集しません。仕組み、協力方法、ビルド方法は[英語版 README](README.md#how-it-works) にあります。

## ライセンスとクレジット

Mod のコードは [MIT ライセンス](LICENSE)です。Defilade の名称、画像、原文は RBGames に帰属し、このライセンスの対象外です。`loader/gdextension_interface.h` は [Godot Engine](https://godotengine.org) のもので、同じく MIT です。
