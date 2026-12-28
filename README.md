<img src="logo.svg" width="96" alt="Logo Vivuzo Clean">

# Vivuzo Clean

Giúp máy tính Windows và điện thoại Android cũ chạy nhẹ hơn. Miễn phí, không quảng cáo.

**[Tải về](../../releases)** · **[Hướng dẫn sử dụng](HUONG-DAN.md)** · [Báo lỗi](../../issues) · [Bảo mật](SECURITY.md)

> Vivuzo Clean là tên mới của **Nhẹ Tênh**. Trong ứng dụng ghi "Vivuzo Clean" từ bản PC 2.1.2 và Mobile 0.4.2; tên tệp tải về vẫn là NheTenh.

## Chọn bản phù hợp

| | Bản PC | Bản Mobile |
|---|---|---|
| Chạy trên | Windows 10, 11 | Android 7 trở lên |
| Tệp cần tải | `NheTenhPC.zip` | `NheTenh.apk` |
| Dọn dẹp | Tệp rác, bộ đệm, ứng dụng ít dùng | Bộ nhớ đệm (chế độ Tự động) |
| Tăng tốc | 35 thiết lập về tốc độ, riêng tư, quảng cáo, AI và hiển thị | Tắt ứng dụng rác của hãng, hạn chế ứng dụng ít dùng chạy nền, giảm hiệu ứng |
| Theo dõi | Ứng dụng tốn RAM, ứng dụng khởi động cùng Windows | RAM, bộ nhớ, pin, nhiệt độ pin |

Cả hai bản có 13 ngôn ngữ và 5 giao diện: Phiếu khám, Chữ to, Đồng hồ xe, Trò chuyện, Khối màu.

## Bắt đầu nhanh

**Máy tính Windows**
1. Mở trang [Releases](../../releases), tải `NheTenhPC.zip` ở bản `pc-v` mới nhất.
2. Bấm chuột phải vào tệp, chọn **Giải nén tất cả**.
3. Mở `Nhe Tenh PC.bat` và bấm **Có** khi Windows hỏi quyền.
4. Bấm **Quét máy**, xem danh sách, rồi bấm **Dọn các mục đã tick**.

**Điện thoại Android**
1. Mở trang [Releases](../../releases) trên điện thoại, tải `NheTenh.apk` ở bản `mobile-v` mới nhất.
2. Mở tệp và cho phép cài từ nguồn này khi Android hỏi.
3. Chọn giao diện, rồi chọn **Có hướng dẫn** nếu mới dùng lần đầu.
4. Mở **Tối ưu**, xem các mục đã tick, rồi bấm **Làm từng bước**.

Các bước chi tiết và cách xử lý khi gặp trục trặc có trong [Hướng dẫn sử dụng](HUONG-DAN.md).

## An toàn
- **Quét chỉ để xem.** Khi dọn và tối ưu, ứng dụng chỉ xử lý những mục bạn đã tick. Riêng hai công cụ **Dừng app chạy nền** và **Dọn bộ nhớ đệm** trên Android chạy ngay khi bấm.
- **Có danh sách bảo vệ.** Bản PC không đề xuất gỡ trình điều khiển và phần mềm diệt virus phổ biến. Bản Mobile không đề xuất tắt thành phần lõi của Android, ứng dụng gọi điện, tin nhắn SMS mặc định và bàn phím đang dùng.
- **Không phải việc nào cũng hoàn tác được:**

| Hoàn tác được | Không hoàn tác được |
|---|---|
| Thiết lập tăng tốc trên PC (trả về đúng giá trị trước khi đổi) | Tệp đã xóa |
| Mục tự khởi động, tác vụ định kỳ, chế độ ngủ đông | Ứng dụng đã gỡ (phải cài lại) |
| Ứng dụng Android đã tắt hoặc hạn chế, hiệu ứng đã giảm | Bản Windows cũ đã dọn |

## Quyền riêng tư
Lần mở đầu, ứng dụng hỏi bạn có đồng ý tự gửi báo lỗi không. Bạn đổi lại được trong **Cài đặt**.
- **Có gửi:** nội dung lỗi, vị trí lỗi trong mã, đời máy (bản Mobile), phiên bản hệ điều hành và ứng dụng.
- **Không gửi:** danh sách ứng dụng, tài khoản, tên máy, tên người dùng, đường dẫn tệp, vị trí.

Ứng dụng kết nối GitHub để kiểm tra bản mới. Có thể tắt tự cập nhật trong **Cài đặt**. Khi tắt, bản PC không kiểm tra nữa; bản Mobile vẫn kiểm tra nhưng không tự tải hay cài.

## Nhà phát triển
Vivuzo Clean do **Đặng Ngọc Sơn**, nhà phát triển cá nhân tại Việt Nam, xây dựng. Liên hệ: sondn3105@gmail.com. Đây là dự án cá nhân, không thuộc hãng điện thoại, Microsoft hay công ty nào.

Nơi tải chính thức duy nhất là trang [Releases](../../releases) của kho này. Cách nhận biết bản giả: xem [SECURITY.md](SECURITY.md).

Mã nguồn được công khai để ai cũng kiểm chứng được. Tên "Vivuzo Clean", "Nhẹ Tênh" và logo chỉ dành cho bản chính thức; bản sửa đổi phải dùng tên và logo khác.

## Dành cho người phát triển
- `mobile/`: ứng dụng Android, Java thuần. `pc/`: ứng dụng Windows, PowerShell và WPF.
- `thu-log/`: mã Google Apps Script nhận báo lỗi. [TU-SUA-LOI.md](TU-SUA-LOI.md): quy trình tự sửa lỗi.
- Kiểm thử nhanh: `bash tools/kiem-thu.sh`. Phần dựng và mở thử chạy khi mở pull request.
- Phát hành: tăng `VERSION`, sửa `GHI-CHU.txt`, đưa vào `main`, rồi bấm Actions > Nhẹ Tênh > Run workflow.

Chế độ Tự động trên Android dùng [Shizuku-API](https://github.com/RikkaApps/Shizuku-API) (giấy phép MIT). Phần tăng tốc của bản PC tham khảo ý tưởng tính năng từ [optimizerDuck](https://github.com/itsfatduck/optimizerDuck); mã nguồn được viết riêng, không dùng mã của dự án đó.
