# 🐱 Mèo Ngũ Hành Thủ Thành — Cat Defender Game

Tài liệu thiết kế game (Game Design Document) cho dự án **Mèo Ngũ Hành Thủ Thành** — game thủ thành (Tower Defense) kết hợp chiến thuật khắc chế Ngũ Hành và roguelite nâng cấp kỹ năng.

## 📄 Tài liệu

- **[GDD_MeoNguHanh_ThuThanh.md](./GDD_MeoNguHanh_ThuThanh.md)** — bản thiết kế đầy đủ **v1.3** (21 mục + phụ lục A).

## 🎮 Tóm tắt nhanh (v1.3)

- **Phe người chơi:** 5 chú mèo Ngũ Hành (**Kim – Mộc – Thủy – Hỏa – Thổ**) đứng trên tường thành, mỗi tướng một hình thức tấn công riêng (cung tên lửa, dây leo trói chân, tia nước, ném đá nổ, rối kim loại đi thẳng gây choáng).
- **Sân mở — không chia làn:** chuột đi tự do theo đường thẳng tới điểm ngẫu nhiên trên tường; tướng tự nhắm **mục tiêu gần nhất** trong tầm bắn hình tròn (riêng rối của Kim Miêu chỉ đi thẳng).
- **20 turn / màn · 5–6 phút / màn:** Tinh Anh ở turn 9, Boss ở turn 15.
- **Ngũ Hành tương khắc:** khắc chế ×1.75 (bỏ qua giáp, chặn hồi sinh), bị khắc ×0.65.
- **Tiến hóa 2 bậc:** buff riêng thứ **4** → bậc 1, thứ **9** → bậc 2 (đổi ngoại hình + chọn 1 trong 3 buff đặc biệt).
- **Chọn 1, 2 hoặc 3 tướng khởi đầu**; tối đa **4 tướng/màn**; các tướng còn lại được **triệu hồi bằng Thẻ Triệu Hồi Tướng trong Rương Gỗ**.
- **Rương buff bắt buộc chọn 1/3 trong 30 giây** — hết giờ hệ thống chọn ngẫu nhiên.
- **10 màn chơi theo 9 thành phố lớn Việt Nam:** Hà Nội (màn 1 hướng dẫn + màn 10 trận cuối), Hải Phòng, Huế, Đà Nẵng, Nha Trang, Đà Lạt, Vũng Tàu, TP. Hồ Chí Minh, Cần Thơ.

## 📌 Trạng thái

Bản thiết kế (chưa triển khai code). Xem mục 20 — Lịch sử phiên bản (v1.0 → v1.3) trong GDD.
