# Hướng dẫn sử dụng Vivuzo Clean

Áp dụng cho bản PC từ 2.1.1 và bản Mobile từ 0.4.1. Trong ứng dụng, tên hiển thị hiện vẫn là "Nhẹ Tênh".

**Mục lục**
- [Trước khi bắt đầu](#trước-khi-bắt-đầu)
- [Phần 1. Máy tính Windows](#phần-1-máy-tính-windows)
- [Phần 2. Điện thoại Android](#phần-2-điện-thoại-android)
- [Phần 3. Câu hỏi thường gặp](#phần-3-câu-hỏi-thường-gặp)
- [Phần 4. Báo lỗi và góp ý](#phần-4-báo-lỗi-và-góp-ý)

## Trước khi bắt đầu
- Chỉ tải tại trang [Releases](../../releases) của kho này.
- Lưu công việc đang làm và đóng bớt ứng dụng.
- Nếu máy có dữ liệu quan trọng, hãy sao lưu trước. Tệp đã xóa và ứng dụng đã gỡ không khôi phục được từ Vivuzo Clean.
- Không chắc một mục là gì thì để nguyên, không tick.

---

## Phần 1. Máy tính Windows

### 1.1. Cài đặt
1. Mở trang [Releases](../../releases), tìm bản mới nhất có tên bắt đầu bằng `pc-v`, tải `NheTenhPC.zip`.
2. Bấm chuột phải vào tệp, chọn **Giải nén tất cả**. Không mở trực tiếp trong tệp ZIP.
3. Mở thư mục vừa giải nén, bấm đúp `Nhe Tenh PC.bat`.
4. Nếu Windows cảnh báo tệp tải từ Internet, hãy kiểm tra lại nguồn tải. Đúng nguồn chính thức thì chọn chạy tiếp.
5. Khi Windows hỏi quyền Quản trị cho Windows PowerShell, bấm **Có**. Quyền này cần để dọn tệp tạm của Windows, gỡ ứng dụng và tắt mục khởi động.

Ứng dụng tự chép vào `C:\Program Files\NheTenhPC` và tạo lối tắt **Nhe Tenh PC** trên màn hình nền. Từ lần sau, mở bằng lối tắt này. Có thể xóa tệp ZIP và thư mục đã giải nén.

### 1.2. Lần mở đầu
1. **Chọn giao diện.** Người lớn tuổi nên chọn **Chữ to**. Muốn đổi ngôn ngữ, bấm nút **Language** ở góc trên.
2. **Tự động gửi báo lỗi?** Chọn **Đồng ý** hoặc **Không gửi**.

Cả hai lựa chọn đều đổi lại được trong **Cài đặt**.

### 1.3. Các trang trong ứng dụng

| Trang | Dùng để |
|---|---|
| **Trang chủ** | Xem tình trạng RAM và ổ C, bắt đầu quét |
| **Dọn máy** | Dọn tệp rác, gỡ ứng dụng, tắt mục chạy nền |
| **Tăng tốc** | Bật tắt thiết lập Windows |
| **App tốn RAM** | Xem và đóng ứng dụng chiếm nhiều RAM |
| **Khởi động** | Chọn ứng dụng được mở cùng Windows |
| **Hoàn tác** | Trả lại thay đổi, tạo điểm khôi phục |
| **Cài đặt** | Giao diện, ngôn ngữ, tự cập nhật, báo lỗi |

### 1.4. Dọn máy
1. Ở **Trang chủ**, bấm **Quét máy** và chờ đủ 6 bước. Quét không thay đổi gì trên máy.
2. Xem danh sách. Nhóm **Tệp rác an toàn** đã được tick sẵn, các nhóm khác do bạn chọn.
3. Xem tổng số mục và dung lượng ở cuối trang.
4. Bấm **Dọn các mục đã tick**, đọc lại hộp xác nhận, rồi đồng ý.
5. Chờ ứng dụng báo kết quả, sau đó khởi động lại máy.

| Nhóm | Gồm những gì | Lưu ý |
|---|---|---|
| **Tệp rác an toàn** | Tệp tạm, nhật ký, bộ đệm trình duyệt, bộ đệm đồ họa, bộ cài Windows Update cũ | Không mất đăng nhập hay lịch sử trình duyệt |
| **Tự khởi động cùng Windows** | Ứng dụng tự mở khi bật máy | Chỉ tắt tự khởi động, ứng dụng vẫn còn. Không tắt mục của phần mềm diệt virus |
| **Dữ liệu cần cân nhắc** | Thùng rác, bản Windows cũ, bộ cài đã tải, mô hình AI | Xóa hẳn. Đọc mô tả từng mục trước khi tick |
| **Hệ thống** | Ngủ đông, thành phần Windows cũ, Edge chạy nền | Đọc bảng bên dưới trước khi tick |
| **Tác vụ chạy định kỳ** | Tác vụ do ứng dụng khác đặt lịch | Tắt có thể làm ứng dụng đó ngừng tự cập nhật. Không tắt mục của phần mềm diệt virus |
| **Ứng dụng đã cài (gỡ)** | Phần mềm trên máy, kèm lần dùng cuối nếu có | Gỡ hẳn, muốn dùng phải cài lại |
| **App có sẵn của Windows (gỡ)** | Ứng dụng Microsoft cài sẵn mà nhiều người không dùng | Gỡ cho mọi tài khoản trên máy. Cài lại được từ Microsoft Store |
| **Ứng dụng Store (gỡ)** | Ứng dụng của hãng khác cài từ Microsoft Store | Gỡ cho mọi tài khoản trên máy |

**Các mục cần đọc kỹ**

| Mục | Điều sẽ xảy ra |
|---|---|
| **Thùng rác** | Xóa hẳn tệp trong Thùng rác của ổ C. |
| **Bản Windows cũ** | Không quay lại bản Windows trước được nữa. |
| **Dọn thành phần Windows cũ** | Có thể mất 10–30 phút. Cắm sạc và không tắt máy giữa chừng. |
| **Mô hình AI: LM Studio** | Từ bản 2.1.2, chỉ xóa mô hình đã tải. Bản 2.1.1 trở về trước xóa cả cuộc trò chuyện và cài đặt của LM Studio, nên hãy cập nhật trước khi dọn mục này. |
| **Tắt chế độ ngủ đông** | Giải phóng dung lượng ổ C nhưng mất ngủ đông và khởi động nhanh. |

Khi gỡ ứng dụng, chương trình đang mở có thể bị đóng ngay. Hãy lưu công việc trước.

Các thư mục cá nhân như Documents, Desktop, Downloads, Pictures, Videos, Music và OneDrive được bảo vệ, bước dọn thư mục không xóa vào đó.

### 1.5. Tăng tốc
1. Mở **Tăng tốc**. Danh sách chỉ hiện những thiết lập phù hợp với phiên bản Windows đang dùng.
2. Lọc theo nhóm nếu cần: **Tốc độ**, **Riêng tư**, **Bớt quảng cáo và làm phiền**, **AI của Windows**, **Hiển thị và thao tác**.
3. Bấm **Chọn mục khuyên dùng**, hoặc tự gạt từng mục.
4. Bấm **Áp dụng** và xác nhận.
5. Khởi động lại máy để có tác dụng đầy đủ.

Gạt tắt một mục rồi bấm **Áp dụng** là trả về giá trị trước khi ứng dụng thay đổi. Với mục đã được bật từ trước bằng cách khác, ứng dụng đưa về mặc định của Windows.

**Các mục có nhãn "Cân nhắc"**

| Mục | Ảnh hưởng |
|---|---|
| **Không cho app Store chạy nền** | Thư, lịch, báo thức có thể báo chậm |
| **Tắt lập chỉ mục tìm kiếm** | Hợp với máy ổ HDD, nhưng tìm tệp sẽ chậm hơn |
| **Chế độ hiệu năng cao** | Laptop nhanh hết pin hơn |
| **Tắt định vị** | Thời tiết, bản đồ, Tìm thiết bị sẽ không biết vị trí |

<details>
<summary><b>Danh sách đủ 35 thiết lập</b> (★ = nằm trong "Chọn mục khuyên dùng")</summary>

**Tốc độ**
- Giảm hiệu ứng cửa sổ và thanh tác vụ ★
- Tắt hiệu ứng trong suốt ★
- Mở menu nhanh hơn ★
- Tắt quay màn hình game chạy nền ★
- Không gửi bản cập nhật cho máy khác ★
- Không cho app Store chạy nền (Cân nhắc)
- Tắt lập chỉ mục tìm kiếm (Cân nhắc)
- Chế độ hiệu năng cao (Cân nhắc)

**Riêng tư**
- Chỉ gửi dữ liệu chẩn đoán bắt buộc ★
- Tắt mã quảng cáo cá nhân ★
- Không lưu lịch sử hoạt động ★
- Không thu thập cách gõ và viết tay
- Tắt định vị (Cân nhắc)

**Bớt quảng cáo và làm phiền**
- Tắt gợi ý và app tự cài ★
- Tắt mẹo và quảng cáo trên màn hình khóa ★
- Tắt quảng cáo trong File Explorer ★
- Tắt gợi ý trong menu Start ★ (Windows 11)
- Chỉ tìm trong máy, không tìm trên Bing ★
- Tắt bảng tiện ích Widgets (Windows 11)
- Tắt tin tức trên thanh tác vụ (chỉ Windows 10)

**AI của Windows**
- Tắt Recall ★ (Windows 11 bản 24H2 trở lên)
- Tắt Click to Do (Windows 11 bản 24H2 trở lên)

**Hiển thị và thao tác**
- Hiện đuôi tệp
- Hiện tệp ẩn
- Mở File Explorer vào This PC
- Giao diện tối
- Thanh tác vụ căn trái (Windows 11)
- Menu chuột phải kiểu cũ (Windows 11)
- Thêm nút Kết thúc tác vụ (Windows 11 bản 23H2 trở lên)
- Ẩn nút Task View
- Thu ô tìm kiếm thành biểu tượng
- Lưu lịch sử bộ nhớ tạm
- Bật Num Lock khi mở máy
- Tắt phím dính
- Tắt gia tốc chuột

</details>

### 1.6. App tốn RAM
Trang này liệt kê tối đa 15 ứng dụng dùng nhiều RAM nhất. Phần của Windows được gộp thành một dòng và không đóng được.

Bấm **Đóng** để đóng một ứng dụng. Lệnh này giống bấm dấu X. Phần lớn ứng dụng sẽ hỏi lưu, nhưng bạn nên lưu công việc trước khi đóng. Ứng dụng không có cửa sổ đang mở thì không có nút **Đóng**.

Máy dùng ổ cứng quay (HDD) hoặc có RAM từ 4 GB trở xuống sẽ thấy thêm lời khuyên.

### 1.7. Khởi động cùng Windows
1. Mở **Khởi động**.
2. Gạt tắt ứng dụng không cần mở cùng máy.
3. Bấm **Áp dụng**.

Ứng dụng vẫn còn trên máy và vẫn mở bằng tay bình thường. Muốn bật lại, gạt bật rồi bấm **Áp dụng** ngay tại trang này.

### 1.8. Hoàn tác
- **Tăng tốc và riêng tư:** bấm **Bật lại … mục** để trả lại toàn bộ thiết lập đã đổi.
- **Từng lần dọn:** bấm **Bật lại … mục** ở dòng "Lần dọn …" để khôi phục mục khởi động, tác vụ và cài đặt hệ thống đã tắt trong lần đó.
- **Khởi động:** ứng dụng đã tắt ở trang **Khởi động** thì bật lại ngay tại trang đó.
- **Điểm khôi phục:** bấm **Tạo ngay** trước khi thay đổi nhiều. Nếu chưa tạo được, trong cửa sổ Windows vừa mở, hãy bật Bảo vệ hệ thống cho ổ C rồi thử lại.

### 1.9. Cập nhật
Khi bật **Tự cập nhật**, ứng dụng kiểm tra bản mới mỗi lần mở. Có bản mới thì **Trang chủ** hiện thông báo:
- Bấm **Cập nhật ngay**: ứng dụng tự đóng, cập nhật rồi mở lại.
- Không bấm: bản mới được cài sau khi bạn đóng ứng dụng.

Bản cập nhật chỉ được cài khi đúng chữ ký của nhà phát triển. Nếu tắt **Tự cập nhật**, bạn cần tự tải bản mới ở trang [Releases](../../releases).

### 1.10. Gỡ Vivuzo Clean
1. Vào **Hoàn tác** và trả lại các thay đổi không muốn giữ. **Làm bước này trước**, vì dữ liệu hoàn tác bị xóa cùng ứng dụng.
2. Mở **Cài đặt Windows > Ứng dụng**, tìm **Nhẹ Tênh PC**, chọn **Gỡ cài đặt**.

---

## Phần 2. Điện thoại Android

### 2.1. Cài đặt
1. Trên điện thoại, mở trang [Releases](../../releases), tìm bản mới nhất có tên bắt đầu bằng `mobile-v`, tải `NheTenh.apk`.
2. Mở tệp vừa tải. Nếu Android chặn, bật **Cho phép từ nguồn này** cho trình duyệt đang dùng, rồi quay lại bấm **Cài đặt**.
3. Nếu Google Play Protect cảnh báo ứng dụng lạ, hãy kiểm tra lại nguồn tải trước khi quyết định cài.
4. Mở ứng dụng, chọn xong các bước ở [mục 2.2](#22-lần-mở-đầu), rồi vào **Cài đặt > Giới thiệu** và kiểm tra có dòng **✓ Bản chính thức**. Không thấy dòng này thì gỡ và tải lại từ trang chính thức.

### 2.2. Lần mở đầu
1. **Chọn giao diện.** Muốn đổi ngôn ngữ, bấm nút **Language**.
2. **Chọn chế độ:**

| | Có hướng dẫn | Tự động |
|---|---|---|
| Cách làm | Ứng dụng mở đúng trang cài đặt và chỉ chỗ bấm | Bấm một lần, ứng dụng xử lý cả danh sách |
| Cần cài thêm | Không | Shizuku (miễn phí, không cần root) |
| Hoàn tác trong ứng dụng | Không, bật lại trong Cài đặt của máy | Có |
| Dọn bộ nhớ đệm, đo RAM từng app | Không | Có |
| Phù hợp với | Người mới dùng | Người quen dùng điện thoại |

3. **Tự động gửi báo lỗi?** Chọn **Đồng ý** hoặc **Không gửi**.

### 2.3. Tối ưu bằng chế độ Có hướng dẫn
1. Mở **Tối ưu**. Vị trí nút tùy giao diện:
   - **Phiếu khám**, **Đồng hồ xe**: thanh nút ở cuối màn hình.
   - **Chữ to**: nút **Làm máy nhẹ hơn**.
   - **Trò chuyện**: nút **Ừ, bắt đầu** (không hiện khi máy không có việc nên làm).
   - **Khối màu**: ô màu cam đầu tiên.
2. Xem danh sách. Mục đã tick là an toàn, có thể bỏ tick mục bạn đang dùng.
3. Bấm **Làm từng bước**.
4. Với mỗi mục, đọc chỉ dẫn, bấm **Mở trang ứng dụng**, làm theo rồi quay lại. Nút **Tắt** trên máy bị mờ thì chọn **Bỏ qua**.
5. Lặp lại đến khi ứng dụng báo **Đã xong danh sách**.

| Nhóm | Ý nghĩa |
|---|---|
| **Hệ thống** | Giảm hiệu ứng chuyển cảnh để mở ứng dụng nhanh hơn |
| **Rác của hãng** | Ứng dụng cài sẵn an toàn để tắt, đã tick sẵn |
| **Ít dùng** | Ứng dụng từ 14 ngày chưa mở, do bạn tự quyết định |
| **Cân nhắc** | Chỉ tắt nếu bạn không dùng, ví dụ trình duyệt hoặc kho ứng dụng của hãng. Giữ đám mây của hãng nếu đang dùng để sao lưu |

Tắt hoặc hạn chế không xóa dữ liệu. Riêng nút **Gỡ** ở nhóm **Ít dùng** sẽ gỡ hẳn ứng dụng và dữ liệu của ứng dụng đó trên máy.

Nên giữ nguyên ứng dụng ngân hàng, ví điện tử, xác thực và VPN. Vivuzo Clean nhận ra một số ứng dụng loại này và ghi "App bảo mật, nên giữ", nhưng không nhận ra hết. Không thấy ghi chú không có nghĩa là nên gỡ. Gỡ ứng dụng xác thực có thể làm mất mã đăng nhập.

### 2.4. Tìm ứng dụng lâu không dùng
1. Vào **Cài đặt > Tìm app lâu không dùng**, bấm **Mở Cài đặt**.
2. Chọn **Nhẹ Tênh**, bật quyền rồi quay lại.
3. Mở **Tối ưu**, xem nhóm **Ít dùng**.

Nếu máy báo cài đặt bị hạn chế: mở **Thông tin ứng dụng** của Nhẹ Tênh, bấm dấu ba chấm ở góc trên, chọn cho phép cài đặt bị hạn chế, rồi thử lại. Tên mục có thể khác tùy hãng máy.

### 2.5. Thiết lập chế độ Tự động
Vào **Cài đặt > Giao diện**, bấm **Chế độ: …** và chọn **Tự động**. Sau đó làm theo thẻ **Thiết lập chế độ Tự động**:

1. **Cài Shizuku:** bấm **Tải Shizuku**, cài rồi quay lại.
2. **Khởi động Shizuku.**
   - *Android 11 trở lên:*
     1. Vào **Cài đặt > Giới thiệu điện thoại**, bấm 7 lần vào **Số bản dựng**.
     2. Kết nối Wi-Fi. Trong **Tùy chọn nhà phát triển**, bật **Gỡ lỗi không dây**.
     3. Mở Shizuku, ghép nối và khởi động.
   - *Android 7 đến 10:*
     1. Bấm 7 lần vào **Số bản dựng**, rồi bật **Gỡ lỗi USB**.
     2. Cắm vào máy tính có ADB, chạy lệnh hiện trong Shizuku.
3. **Cho phép Nhẹ Tênh:** bấm **Cho phép** và xác nhận.

**Mỗi lần khởi động lại điện thoại, phải khởi động lại Shizuku.** Khi Shizuku chưa chạy, ứng dụng ghi "Tự động (chưa xong)" và tạm chuyển sang làm từng bước.

### 2.6. Dùng chế độ Tự động
- **Tối ưu:** tick mục cần xử lý, bấm **Áp dụng** và xác nhận.
- **Cài đặt > Công cụ** (hai công cụ cuối chạy ngay khi bấm, không hỏi lại):
  - **App nào đang tốn RAM?** Xem dung lượng từng ứng dụng. Chạm vào một ứng dụng để mở trang quản lý.
  - **Dừng app chạy nền:** giải phóng RAM. Một số ứng dụng có thể tự chạy lại sau đó.
  - **Dọn bộ nhớ đệm:** xóa tệp đệm, không xóa tài khoản hay dữ liệu cá nhân.

Ở chế độ Có hướng dẫn, muốn dọn bộ nhớ đệm thì vào từng ứng dụng nặng, chọn **Bộ nhớ**, bấm **Xóa bộ nhớ đệm**.

### 2.7. Hoàn tác
Ở giao diện **Chữ to**, nút **Hoàn tác** tên là **Bật lại như cũ**.

- **Thay đổi do chế độ Tự động:** mở **Hoàn tác**, bấm **Hoàn tác** ở từng mục hoặc **Hoàn tác tất cả**. Shizuku phải đang chạy.
- **Ứng dụng bạn tự tắt theo hướng dẫn:** vào **Cài đặt > Ứng dụng** của máy, chọn ứng dụng, bấm **Bật**. Với ứng dụng đã hạn chế, vào mục **Pin** của ứng dụng đó và bỏ hạn chế.
- **Hiệu ứng tự chỉnh:** trong **Tùy chọn nhà phát triển**, đặt lại 3 mục tỷ lệ hoạt ảnh về **1x**.

### 2.8. Cập nhật
Vào **Cài đặt > Cập nhật và báo lỗi**, bấm **Kiểm tra bản mới**. Có bản mới thì trang chủ hiện nút **Cập nhật ngay**. Lần đầu cập nhật, Android yêu cầu bật **Cho phép từ nguồn này** cho Nhẹ Tênh.

Khi bật **Tự cập nhật**, ứng dụng tải sẵn bản mới lúc có Wi-Fi không giới hạn dung lượng. Từ Android 12, bản mới có thể tự cài khi bạn rời ứng dụng. Không cần gỡ bản cũ trước khi cập nhật.

### 2.9. Gỡ Vivuzo Clean
1. Vào **Hoàn tác** và trả lại các thay đổi không muốn giữ. **Làm bước này trước**, vì danh sách hoàn tác bị xóa cùng ứng dụng.
2. Giữ biểu tượng ứng dụng, chọn **Gỡ cài đặt**. Không cần Shizuku nữa thì gỡ luôn Shizuku.

---

## Phần 3. Câu hỏi thường gặp

**Quét có làm thay đổi máy không?**
Không. Dọn máy và tối ưu chỉ thực hiện những mục bạn đã tick. Riêng **Dừng app chạy nền** và **Dọn bộ nhớ đệm** trên Android chạy ngay khi bấm.

**Dọn xong, dung lượng tăng ít hơn dự kiến?**
Một số tệp đang được sử dụng nên chưa xóa được. Khởi động lại máy, quét và dọn lại.

**Có mục báo "chưa làm được"?**
Khởi động lại máy rồi thử lại. Với phần mềm Windows không gỡ được, hãy gỡ trong **Cài đặt Windows > Ứng dụng**.

**Bản PC báo "Không quét được"?**
Đóng ứng dụng, mở lại bằng lối tắt và bấm **Có** khi Windows hỏi quyền.

**Vì sao không thấy Chrome, Office hay phần mềm diệt virus phổ biến trong danh sách gỡ?**
Các phần mềm này nằm trong danh sách bảo vệ nên ứng dụng không đề xuất gỡ.

**Trang Tăng tốc của tôi không đủ 35 mục?**
Ứng dụng ẩn những mục không phù hợp với phiên bản Windows hoặc cấu hình của máy.

**Đổi ngôn ngữ trên PC xong thì mất danh sách đã quét?**
Danh sách cũ ghi bằng ngôn ngữ trước đó. Bạn chỉ cần quét lại.

**Tắt nhầm ứng dụng trên điện thoại?**
Xem [mục 2.7](#27-hoàn-tác). Dữ liệu của ứng dụng vẫn còn.

**Chế độ Tự động đang dùng được thì ngừng?**
Thường do điện thoại đã khởi động lại. Mở Shizuku và khởi động lại dịch vụ.

**Bao lâu nên dọn một lần?**
Không cần dọn hằng ngày. Nên quét khi ổ đĩa gần đầy hoặc máy chạy chậm.

---

## Phần 4. Báo lỗi và góp ý
Gửi tại trang [Issues](../../issues) hoặc email sondn3105@gmail.com, kèm:
- Đời máy, phiên bản Windows hoặc Android.
- Phiên bản ứng dụng, xem trong **Cài đặt**.
- Các bước dẫn đến lỗi và ảnh chụp màn hình.

Che thông tin cá nhân trong ảnh trước khi gửi, vì trang Issues là công khai. Nếu phát hiện lỗ hổng bảo mật, vui lòng làm theo [SECURITY.md](SECURITY.md), không đăng công khai.
