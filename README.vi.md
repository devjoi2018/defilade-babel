<div align="center">

# Defilade Babel

**Thêm ngôn ngữ vào menu tùy chọn của [Defilade](https://store.steampowered.com/app/5246700/Defilade/).**

[English](README.md) · [Español](README.es.md) · [Português](README.pt_BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · **Tiếng Việt** · [日本語](README.ja.md) · [한국어](README.ko.md)

<img src="docs/options.jpg" alt="Menu tùy chọn của Defilade với danh sách ngôn ngữ" width="760">

</div>

---

Mod miễn phí do người hâm mộ làm. Đây không phải sản phẩm chính thức và không liên kết với RBGames. Bạn cần sở hữu trò chơi trên Steam.

> [!NOTE]
> Bản dịch được làm bằng AI nên một số câu có thể sai hoặc nghe lạ. Nếu thấy câu dịch dở hoặc vấn đề khác, hãy [mở một issue](https://github.com/devjoi2018/defilade-babel/issues/new), kèm ảnh chụp màn hình nếu có thể.

## Ngôn ngữ

| Ngôn ngữ | Tình trạng |
| --- | --- |
| Español (Latinoamérica) | Hoàn tất |
| Português (Brasil) | Hoàn tất |
| Français | Hoàn tất |
| Deutsch | Hoàn tất |
| Italiano | Hoàn tất |
| Polski | Hoàn tất |
| Türkçe | Hoàn tất |
| Русский | Hoàn tất |
| Українська | Hoàn tất |
| Tiếng Việt | Hoàn tất |
| 日本語 | Hoàn tất |
| 한국어 | Hoàn tất |

Để đề nghị ngôn ngữ khác, hãy mở một [issue](https://github.com/devjoi2018/defilade-babel/issues).

Mod dịch menu, tùy chọn, wiki, hướng dẫn, thông báo, bong bóng thoại và tin vô tuyến. Giọng nói và hình ảnh trong wiki vẫn là tiếng Anh.

## Cài đặt

1. Đóng Defilade. Nếu có mod ngôn ngữ khác, hãy gỡ nó trước.
2. Tải `defilade-babel.zip` từ [bản phát hành mới nhất](https://github.com/devjoi2018/defilade-babel/releases/latest).
3. Trong Steam, nhấp chuột phải vào **Defilade** → **Quản lý** → **Duyệt các tệp cục bộ**. Thư mục trò chơi sẽ mở ra.
4. Giải nén tệp zip vào đó. `hid.dll` và thư mục `babel` phải nằm cạnh `Defilade.exe`.
5. Mở trò chơi, vào **OPTIONS** và chọn ngôn ngữ ở góc trên bên phải. Các mũi tên hiện những ngôn ngữ còn lại.

Không cần cài gì thêm. Trò chơi khởi động bằng tiếng Anh cho đến khi bạn chọn, và sẽ nhớ lựa chọn đó.

**Để cập nhật mod**, đóng trò chơi, giải nén tệp zip mới vào cùng chỗ và đồng ý thay thế tệp. Mod không bao giờ tự cập nhật.

**Để gỡ cài đặt**, đóng trò chơi rồi xóa `hid.dll` và thư mục `babel`.

## Tương thích

- Windows và Defilade **v0.1.277**.
- **Mỗi lần chỉ dùng một mod ngôn ngữ.** Các mod dịch khác cho Defilade cũng có thể dùng `hid.dll` hoặc sửa cùng menu. Hãy gỡ chúng trước khi cài mod này và đừng trộn lẫn tệp.
- **Chơi được ở chế độ nhiều người chơi.** Chỉ bạn cần cài mod: bạn có thể chơi với bạn bè không có mod, và ngôn ngữ chỉ thay đổi trên máy của bạn.
- Sau khi trò chơi cập nhật, văn bản mới hiện bằng tiếng Anh. Nếu menu ngôn ngữ thay đổi, các ngôn ngữ thêm vào sẽ biến mất cho đến khi mod được cập nhật; mod được thiết kế để trò chơi vẫn khởi động bình thường.

## Sự cố thường gặp

**Không thấy ngôn ngữ của tôi.** Kiểm tra `hid.dll` có nằm cùng thư mục với `Defilade.exe`, không phải trong thư mục khác. Nếu trò chơi vừa cập nhật, hãy tìm phiên bản mới của mod.

**Phần mềm diệt virus cảnh báo `hid.dll`.** Điều này có thể xảy ra với các mod được nạp theo cách này: tệp không có chữ ký và trò chơi mở nó khi khởi động, đủ để một số phần mềm nghi ngờ. Việc duy nhất nó làm là thêm ngôn ngữ vào menu. Nó không kết nối internet, không thu thập dữ liệu, và toàn bộ mã nguồn ở đây để ai cũng đọc được: hãy bắt đầu từ [`loader/hid.c`](loader/hid.c). Nếu muốn, bạn có thể [tự biên dịch](README.md#contributing). Không cần tắt phần mềm diệt virus, và nếu còn băn khoăn, hãy [hỏi trong một issue](https://github.com/devjoi2018/defilade-babel/issues/new) trước khi cài.

**Văn bản hiện tiếng Anh, bị cắt hoặc nghe lạ.** Hãy mở một [issue](https://github.com/devjoi2018/defilade-babel/issues) kèm ảnh chụp màn hình.

## Thông tin thêm

Mod không sửa tệp gốc, không kết nối internet và không thu thập dữ liệu. Cách hoạt động, cách đóng góp và cách biên dịch có trong [README tiếng Anh](README.md#how-it-works).

## Giấy phép và ghi công

Mã của mod dùng [giấy phép MIT](LICENSE). Defilade cùng tên, hình ảnh và văn bản gốc thuộc về RBGames và không nằm trong giấy phép này. `loader/gdextension_interface.h` lấy từ [Godot Engine](https://godotengine.org), cũng theo MIT.
