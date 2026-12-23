# 🐱 Mèo Ngũ Hành Thủ Thành — Cat Defender Game

Tài liệu thiết kế game (Game Design Document) cho dự án **Mèo Ngũ Hành Thủ Thành** — game thủ thành (Tower Defense) kết hợp chiến thuật khắc chế Ngũ Hành và roguelite nâng cấp kỹ năng.

## 📄 Tài liệu

- **[GDD_MeoNguHanh_ThuThanh.md](./GDD_MeoNguHanh_ThuThanh.md)** — bản thiết kế đầy đủ **v1.8** (22 mục + phụ lục A).

## 🎮 Tóm tắt nhanh (v1.8)

- **Phe người chơi:** 5 chú mèo Ngũ Hành (**Kim – Mộc – Thủy – Hỏa – Thổ**) đứng trên tường thành, mỗi tướng một hình thức tấn công riêng (cung tên lửa, dây leo trói chân, tia nước, ném đá nổ, rối kim loại đi thẳng gây choáng).
- **Sân mở — không chia làn (v1.7):** **tường thành ở bên TRÁI** với **4 slot tướng xếp 1 hàng** (①–④, người chơi **chọn 1 trong 4 slot** cho mỗi tướng); **chuột zombie tràn vào từ bên PHẢI**, đi thẳng tới điểm ngẫu nhiên trên tường; tướng tự nhắm **mục tiêu gần nhất** trong tầm bắn (riêng rối của Kim Miêu chỉ đi thẳng vuông góc tường, hướng sang phải).
- **Tầm bắn theo chiều sâu sân (v1.8):** **Hỏa · Thủy · Kim = 7 ô — TOÀN BẢN ĐỒ** · **Mộc = 3,5 ô — TỪ GIỮA BẢN ĐỒ** · **Thổ = ≈2,3 ô — 1/3 BẢN ĐỒ (ngắn nhất)**; tầm không phụ thuộc hàng (y) và có trần 7 ô (GDD mục 4.2, 6.1–6.7).
- **20 turn / màn · 5–6 phút / màn:** Tinh Anh ở turn 9, Boss ở turn 15.
- **Ngũ Hành tương khắc:** khắc chế ×1.75 (bỏ qua giáp, chặn hồi sinh), bị khắc ×0.65.
- **Tiến hóa 2 bậc:** buff riêng thứ **4** → bậc 1, thứ **9** → bậc 2 (đổi ngoại hình + chọn 1 trong 3 buff đặc biệt).
- **Chọn 1, 2 hoặc 3 tướng khởi đầu**; tối đa **4 tướng/màn**; các tướng còn lại được **triệu hồi bằng Thẻ Triệu Hồi Tướng trong Rương Gỗ**.
- **Rương buff bắt buộc chọn 1/3 trong 30 giây** — hết giờ hệ thống chọn ngẫu nhiên.
- **10 màn chơi theo 9 thành phố lớn Việt Nam:** Hà Nội (màn 1 hướng dẫn + màn 10 trận cuối), Hải Phòng, Huế, Đà Nẵng, Nha Trang, Đà Lạt, Vũng Tàu, TP. Hồ Chí Minh, Cần Thơ.
- **Phong cách hình ảnh (v1.4):** hoạt hình 2D vẽ tay — **nét mực gai góc kiểu Don't Starve Together** cho nhân vật & đạo cụ, **màu nước ấm kiểu hoạt hình Ghibli** cho hậu cảnh 9 thành phố (GDD mục 22).
- **Nhân vật nhân hóa (v1.4):** tướng mèo & quân chuột **đứng thẳng, mặc quần áo như con người, luôn lộ mặt và đuôi** — hệ đọc qua màu trang phục + biểu tượng ▲✿●◆■ + đạo cụ (GDD mục 22.3–22.5, 7.8).
- **Giới tính tướng (v1.5):** **Mộc Miêu & Thủy Miêu là nữ**; **Kim Miêu, Hỏa Miêu, Thổ Miêu là nam** — thể hiện qua dáng, trang phục và xưng hô ("cô"/"chú"), không ảnh hưởng chỉ số (GDD mục 6.1–6.8, 22.3 H8, 22.4).
- **5 giống mèo phổ biến (v1.6):** **Kim = Anh lông ngắn** · **Mộc = mèo ta/mướp Việt Nam** · **Thủy = Ba Tư** · **Hỏa = Mỹ lông ngắn** · **Thổ = Munchkin (chân ngắn)** — đặc trưng giống đọc qua tai – mõm – lông – đuôi, giữ nguyên qua tiến hóa (GDD mục 6.1, 22.3 H9, 22.4).

## 📌 Trạng thái

Bản thiết kế (chưa triển khai code). Xem mục 20 — Lịch sử phiên bản (v1.0 → v1.8) trong GDD.
