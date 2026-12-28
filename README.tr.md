<div align="center">

# Defilade Babel

**[Defilade](https://store.steampowered.com/app/5246700/Defilade/) seçenekler menüsüne yeni diller ekler.**

[English](README.md) · [Español](README.es.md) · [Português](README.pt_BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · **Türkçe** · [Русский](README.ru.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [日本語](README.ja.md) · [한국어](README.ko.md)

<img src="docs/options.jpg" alt="Dil listesiyle Defilade seçenekler menüsü" width="760">

</div>

---

Bir hayranın hazırladığı ücretsiz mod. Resmî değildir ve RBGames ile bağlantısı yoktur. Oyuna Steam’de sahip olmanız gerekir.

> [!NOTE]
> Çeviriler yapay zekâ ile yapıldı, bu yüzden bazı cümleler yanlış olabilir veya tuhaf gelebilir. Kötü bir çeviri ya da başka bir sorun görürseniz mümkünse ekran görüntüsüyle [bir issue açın](https://github.com/devjoi2018/defilade-babel/issues/new).

## Diller

| Dil | Durum |
| --- | --- |
| Español (Latinoamérica) | Tamam |
| Português (Brasil) | Tamam |
| Français | Tamam |
| Deutsch | Tamam |
| Italiano | Tamam |
| Polski | Tamam |
| Türkçe | Tamam |
| Русский | Tamam |
| Українська | Tamam |
| Tiếng Việt | Tamam |
| 日本語 | Tamam |
| 한국어 | Tamam |

Başka bir dil istemek için bir [issue](https://github.com/devjoi2018/defilade-babel/issues) açın.

Mod; menüleri, seçenekleri, wikiyi, eğitimi, uyarıları, konuşma balonlarını ve telsiz mesajlarını çevirir. Sesler ve wikideki resimler İngilizce kalır.

## Kurulum

1. Defilade’i kapatın. Başka bir dil modunuz varsa önce onu kaldırın.
2. [Son sürümden](https://github.com/devjoi2018/defilade-babel/releases/latest) `defilade-babel.zip` dosyasını indirin.
3. Steam’de **Defilade**’e sağ tıklayın → **Yönet** → **Yerel dosyalara göz at**. Oyun klasörü açılır.
4. Zip dosyasını oraya çıkarın. `hid.dll` ve `babel` klasörü `Defilade.exe` ile yan yana olmalıdır.
5. Oyunu açın, **OPTIONS** menüsüne girin ve sağ üstten dilinizi seçin. Oklar diğer dilleri gösterir.

Başka bir şey kurmanız gerekmez. Siz seçene kadar oyun İngilizce açılır ve seçiminizi hatırlar.

**Modu güncellemek için** oyunu kapatın, yeni zip dosyasını aynı yere çıkarın ve dosyaların değiştirilmesini onaylayın. Mod kendini asla güncellemez.

**Kaldırmak için** oyunu kapatın, `hid.dll` dosyasını ve `babel` klasörünü silin.

## Uyumluluk

- Windows ve Defilade **v0.1.277**.
- **Aynı anda yalnızca bir dil modu.** Defilade için başka çeviri modları da `hid.dll` kullanabilir veya aynı menüyü değiştirebilir. Bunu kurmadan önce onları kaldırın ve dosyalarını karıştırmayın.
- **Çok oyunculu modda çalışır.** Mod yalnızca sizde olsa yeter: modu olmayan arkadaşlarınızla oynayabilirsiniz ve dil yalnızca sizde değişir.
- Oyun güncellendiğinde yeni metinler İngilizce görünür. Oyunun dil menüsü değişirse eklenen diller mod güncellenene kadar kaybolur; mod, oyunun normal açılmaya devam edeceği şekilde tasarlandı.

## Sık karşılaşılan sorunlar

**Dilim listede yok.** `hid.dll` dosyasının başka bir klasörde değil, `Defilade.exe` ile aynı klasörde olduğunu kontrol edin. Oyun yakın zamanda güncellendiyse modun yeni sürümüne bakın.

**Antivirüsüm `hid.dll` için uyarı veriyor.** Bu şekilde yüklenen modlarda olabilir: dosya imzasızdır ve oyun onu açılışta yükler; bu, bazı antivirüslerin şüphelenmesine yeter. Yaptığı tek şey dilleri menüye eklemektir. İnternete bağlanmaz, veri toplamaz ve kodun tamamı herkesin okuması için burada: [`loader/hid.c`](loader/hid.c) ile başlayın. İsterseniz [kendiniz derleyebilirsiniz](README.md#contributing). Antivirüsünüzü kapatmanız gerekmez; hâlâ emin değilseniz kurmadan önce [bir issue açıp sorun](https://github.com/devjoi2018/defilade-babel/issues/new).

**Bir metin İngilizce, kesik ya da tuhaf.** Ekran görüntüsüyle bir [issue](https://github.com/devjoi2018/defilade-babel/issues) açın.

## Daha fazla bilgi

Mod özgün dosyaları değiştirmez, internete bağlanmaz ve veri toplamaz. Nasıl çalıştığı, nasıl katkı yapılacağı ve nasıl derleneceği [İngilizce README](README.md#how-it-works) dosyasındadır.

## Lisans ve emeği geçenler

Modun kodu [MIT lisansı](LICENSE) altındadır. Defilade’in adı, görselleri ve özgün metinleri RBGames’e aittir ve bu lisansın kapsamında değildir. `loader/gdextension_interface.h`, yine MIT lisanslı [Godot Engine](https://godotengine.org) projesinden alınmıştır.
