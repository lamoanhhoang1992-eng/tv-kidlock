# Hướng dẫn Build APK & Cài đặt TV KidLock Pro lên TV Vsmart (Android TV)

## Nội dung đã đóng gói sẵn trong dự án này
1. **Đủ 12 ảnh poster nhân vật hoạt hình gốc** đã nhúng cứng trong `app/src/main/res/drawable/` (cài lên TV là dùng luôn 100% offline, không cần nạp ảnh):
   - `hero_minions.jpg` (Biệt Đội Minions)
   - `hero_sonic.jpg` (Nhím Tốc Độ Sonic — Sonic 3)
   - `hero_mrbean.jpg` (Ngài Bean & Teddy)
   - `hero_wolfoo.jpg` (Chú Sói Nhỏ Wolfoo)
   - `hero_doraemon.jpg` (Mèo Máy Doraemon)
   - `hero_spiderman.jpg` (Người Nhện — Spider-Man: Brand New Day)
   - `hero_pikachu.jpg` (Pikachu Siêu Điện)
   - `hero_pucca.jpg` (Pucca & Garu)
   - `hero_larva.jpg` (Ấu Trùng Larva)
   - `hero_superwings.jpg` (Đội Bay Siêu Đẳng)
   - `hero_angrybirds.jpg` (Angry Birds)
   - `hero_trainwarrior.jpg` (Chiến Binh Tàu Bọc Thép)
2. **Kho 600 câu hỏi tĩnh + 500+ phép Toán tự sinh** (chống trùng lặp bằng thuật toán bộ bài xáo trộn):
   - 150 Đố vui + 150 Khoa học + 150 Tiếng Việt + 150 Tiếng Anh (`app/src/main/assets/questions_vi.json`)
   - 4 cấp độ Toán lớp 1 (phạm vi 10 có hình đếm, phạm vi 20, tròn chục/100, nhân chia cơ bản).
3. **Tự động quét ứng dụng đã cài trên TV Vsmart** (hỗ trợ cả Android TV `LEANBACK_LAUNCHER` và ứng dụng thường): ưu tiên 4 app cốt lõi *SmartTube (ReVanced), YouTube TV, FPT Play, TV360* và cho phép thêm bất kỳ app nào đang cài sẵn trên TV.

---

## Bước 1: Tạo file `.apk` miễn phí trên GitHub (không cần cài Android Studio)
1. Giải nén file `TV_KidLock_Pro_Vsmart_Android_v2.zip` ra máy tính.
2. Truy cập **github.com** (tạo tài khoản miễn phí nếu chưa có) → bấm dấu `+` góc trên phải → **New repository** → đặt tên `tv-kidlock` → bấm **Create repository**.
3. Bấm dòng **uploading an existing file** → mở thư mục `tv-kidlock-android` vừa giải nén → chọn **TẤT CẢ** các file và thư mục bên trong (bắt buộc phải có cả thư mục ẩn `.github`) kéo thả vào trình duyệt → bấm **Commit changes**.
4. Vào tab **Actions** trên GitHub → chọn mục **Build TV KidLock APK** → chờ khoảng 2–3 phút tới khi hiện dấu tích xanh ✓ → kéo xuống phần **Artifacts** → bấm tải **TV-KidLock-APK** → giải nén lấy file **`app-debug.apk`**.

## Bước 2: Bật Gỡ lỗi USB & xem địa chỉ IP trên TV Vsmart
1. Trên TV Vsmart, vào **Cài đặt** → **Tùy chọn thiết bị** → **Giới thiệu** → kéo xuống dòng **Bản dựng (Build)** → bấm phím **OK** liên tiếp **7 lần** tới khi TV báo *"Bạn đã là nhà phát triển"*.
2. Bấm **Back** quay ra **Tùy chọn thiết bị** → vào **Tùy chọn nhà phát triển** → bật **Gỡ lỗi qua USB (USB debugging)**.
3. Quay lại **Cài đặt** → **Mạng và Internet** → chọn Wi-Fi đang kết nối → ghi lại **Địa chỉ IP** của TV (ví dụ: `192.168.1.15`).

## Bước 3: Cài file APK & Cấp FULL quyền khóa cứng bằng 1-Click
1. Tải bộ công cụ **Android Platform-Tools** của Google (tìm từ khóa `platform-tools windows google` rồi giải nén ra thư mục `C:\platform-tools` chứa `adb.exe`).
2. Copy file **`Vsmart_TV_Tool.bat`** (nằm trong thư mục giải nén) đặt vào **cùng thư mục với `adb.exe`**.
3. Đảm bảo máy tính và TV Vsmart dùng **chung 1 mạng Wi-Fi**, sau đó nhấp đúp mở **`Vsmart_TV_Tool.bat`**.
4. Nhập địa chỉ IP của TV → nhìn lên màn hình TV Vsmart sẽ hiện hộp thoại hỏi kết nối → tích **"Luôn cho phép từ máy tính này"** rồi bấm **OK**.
5. Trên menu đen của máy tính:
   - Chọn **số 1** → kéo thả file `app-debug.apk` vào cửa sổ → bấm **Enter** để cài.
   - Chọn **số 2** → công cụ tự động cấp đủ 3 quyền đặc biệt (`SYSTEM_ALERT_WINDOW`, `GET_USAGE_STATS`, `Doze whitelist`) và tự mở ứng dụng **TV KidLock** trên TV.

## Bước 4: Kích hoạt & test trên TV Vsmart
- Mở **TV KidLock** trên TV → nhập mã PIN mặc định **`1234`**.
- Kiểm tra 2 trạng thái quyền đã hiện **`ĐÃ BẬT ✓`**, chọn ứng dụng khóa, chỉnh thời gian (5–240 phút), số câu hỏi (5–100 câu) và bấm **`Khóa thử ngay`** để kiểm tra giao diện 12 nhân vật và bài tập.
