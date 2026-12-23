# 🐱 GDD — MÈO NGŨ HÀNH THỦ THÀNH

> (Tên làm việc: *Ngũ Hành Miêu Vệ Thành*)

| Hạng mục | Nội dung |
|---|---|
| Tên dự án | Mèo Ngũ Hành Thủ Thành |
| Thể loại | Thủ thành (Tower Defense) + chiến thuật khắc chế nguyên tố + roguelite nâng cấp kỹ năng |
| Nền tảng mục tiêu | PC (chuột + phím) / Mobile (cảm ứng) — chơi đơn 1 người |
| Thời lượng 1 màn chơi | 20 turn, **5–6 phút** (mục 3.4) |
| Góc nhìn | 2D ngang, thấy toàn bộ chiến trường |
| Phong cách hình ảnh | Hoạt hình 2D vẽ tay — **nét mực kiểu Don't Starve Together × màu nước hoạt hình Ghibli**; nhân vật **nhân hóa** (mặc quần áo như con người, hở mặt và đuôi) — mục 22 |
| Phiên bản tài liệu | **v1.8** |
| Ngày | 23/12/2026 |
| Trạng thái | Bản thiết kế v1.8 — bổ sung: **tầm bắn theo chiều sâu sân** — **Hỏa · Thủy · Kim = 7 ô (TOÀN BẢN ĐỒ)**, **Mộc = 3,5 ô (TỪ GIỮA BẢN ĐỒ)**, **Thổ = ≈2,3 ô (1/3 BẢN ĐỒ, ngắn nhất)**; thay "tầm bắn hình tròn" v1.2 bằng **dải tầm bắn** (mục 4.2, 6.1–6.7, 12, 17.3, 18); kế thừa v1.7 (tường trái, 4 slot, chuột vào từ phải), v1.6–v1.3 |

---

## Mục lục

1. Tóm tắt & Elevator pitch
2. Mục tiêu thiết kế & Trụ cột
3. Vòng lặp chơi (Core Loop)
4. Cơ chế thủ thành (**sân mở, không làn cố định**, tường bên trái, chuột vào từ bên phải, **4 slot tướng**, **tầm bắn theo chiều sâu sân** — toàn bản đồ / giữa bản đồ / 1/3 bản đồ, mục tiêu gần nhất)
5. Hệ thống Ngũ Hành tương khắc
6. 5 tướng Mèo (kỹ năng trên tường thành + **tiến hóa 2 bậc**)
7. Kẻ địch — Đàn chuột zombie
8. Cấu trúc 20 turn (Tinh Anh turn 9, Boss turn 15)
9. Bảng tình báo & Chọn tướng khởi đầu (**1–3 tướng**)
10. **Triệu hồi tướng** từ Rương Gỗ & giới hạn 4 tướng/màn
11. Rương nâng cấp kỹ năng & luật chọn 1/3 trong 30 giây
12. Danh sách buff (buff rương + **buff đặc biệt tiến hóa**)
13. Công thức sát thương & cân bằng
14. UI/UX & Wireframe
15. Thắng/Thua & Đánh giá sao
16. Tiến trình & mở rộng
17. Ghi chú kỹ thuật (state machine, data schema, RNG)
18. Kịch bản kiểm thử
19. Rủi ro & câu hỏi mở
20. Lịch sử phiên bản
21. **10 màn chơi — 9 thành phố lớn Việt Nam** (màn 1: hướng dẫn)
22. **Định hướng mỹ thuật & tạo hình nhân hóa** (hoạt hình Don't Starve Together × Ghibli) (v1.4)
- Phụ lục A — Đối chiếu yêu cầu gốc

---

## 1. Tóm tắt & Elevator pitch

**Một câu:** *Xem tình báo đàn chuột zombie, chọn 1–3 trong 5 chú mèo Ngũ Hành đứng trên tường thành, dùng cung tên lửa – dây leo – tia nước – đá nổ – rối kim loại để giữ thành qua 20 turn, triệu hồi thêm tướng từ rương, nuôi tướng tiến hóa 2 bậc và du hành qua 10 màn chơi mang dấu ấn 9 thành phố lớn của Việt Nam.*

**Tóm tắt:**

- Thành mèo bị đàn chuột zombie tràn tới theo **20 turn** — mỗi màn chỉ kéo dài **5–6 phút** (mục 3.4). **Chuột vào sân từ phía BÊN PHẢI** và **di chuyển tự do, không chia làn cố định**: mỗi con đi thẳng (sang trái) tới một điểm bất kỳ trên tường thành và **tấn công tường** khi áp sát.
- **5 chú mèo xếp 1 hàng trên tường thành ở phía BÊN TRÁI — 4 slot ①–④**; người chơi **chọn 1 trong 4 slot** cho mỗi tướng. Các tướng chiến đấu bằng 5 hình thức riêng: **Hỏa Miêu** bắn cung tên lửa; **Mộc Miêu** triệu hồi dây leo trói chân; **Thủy Miêu** phóng tia nước; **Thổ Miêu** ném đá nổ; **Kim Miêu** gọi rối kim loại đi thẳng gây sát thương Kim và làm choáng. Tướng **tự nhắm mục tiêu gần nhất** trong **tầm bắn theo chiều sâu sân** (v1.8): **Hỏa Miêu, Thủy Miêu, Kim Miêu bắn toàn bản đồ (7 ô)**; **Mộc Miêu chỉ kích hoạt từ giữa bản đồ (3,5 ô)**; **Thổ Miêu ngắn nhất — 1/3 bản đồ (≈2,3 ô)**. Chỉ **rối kim loại** của Kim Miêu là đi theo đường thẳng cố định.
- 5 tướng mang 5 hệ **Kim – Mộc – Thủy – Hỏa – Thổ**, **tương khắc** theo Ngũ Hành: đánh đúng hệ khắc chế gây ×1.75 và vô hiệu hóa đặc tính phòng thủ của chuột; đánh sai hệ chỉ còn ×0.65.
- **Trước khi vào trận**, người chơi được xem **Bảng Tình Báo** (toàn bộ 20 turn, hệ của từng đợt chuột, hồ sơ Tinh Anh và Boss) để chọn **1, 2 hoặc 3 tướng khởi đầu** (không bắt buộc đủ 3) khắc chế đàn chuột.
- **Mỗi màn chơi chỉ có tối đa 4 tướng mèo xuất hiện**: 1–3 tướng chọn ban đầu + các tướng còn lại được **triệu hồi bằng Thẻ Triệu Hồi Tướng** xuất hiện trong **Rương Gỗ** (v1.3 — đã bỏ Rương Chiêu Mộ). Vì chỉ có 4/5 hệ, người chơi buộc phải chọn *hy sinh hệ nào*.
- Giết chuột có tỉ lệ **rớt rương nâng cấp kỹ năng**. Mở rương → **bắt buộc chọn 1 trong 3 buff**; nếu sau **30 giây** không chọn, **hệ thống tự chọn ngẫu nhiên**.
- **Tiến hóa 2 bậc:** mỗi tướng tiến hóa lần 1 khi nhận **buff nâng cấp thứ 4**, tiến hóa lần 2 khi nhận **buff nâng cấp thứ 9**. Mỗi lần tiến hóa: **đổi ngoại hình** và **chọn 1 buff đặc biệt** (1 trong 3).
- **Phong cách hình ảnh (v1.4):** thế giới hoạt hình 2D **kiểu Don't Starve Together × hoạt hình Ghibli** — nét mực vẽ tay gai góc, bảng màu trầm, gạch bóng chéo cho nhân vật; hậu cảnh màu nước ấm, trong trẻo kiểu Ghibli. **Mèo và chuột đều được nhân hóa:** đứng thẳng bằng hai chân, **mặc quần áo như con người, để lộ mặt và đuôi** (mục 22).
- **Giới tính tướng (v1.5):** **Mộc Miêu** và **Thủy Miêu** là **nữ**; **Kim Miêu, Hỏa Miêu, Thổ Miêu** là **nam** — thể hiện rõ qua dáng người, trang phục nhân hóa và cách xưng hô (mục 6.2–6.8, 22.3 H8, 22.4).
- **5 giống mèo (v1.6):** mỗi tướng là một **giống mèo cảnh phổ biến tại Việt Nam** — **Kim Miêu = Anh lông ngắn** · **Mộc Miêu = mèo ta (mướp Việt Nam)** · **Thủy Miêu = Ba Tư** · **Hỏa Miêu = Mỹ lông ngắn** · **Thổ Miêu = Munchkin (chân ngắn)**; khác biệt giống đọc qua tai, mõm, bộ lông, đuôi (mục 6.1, 22.3 H9, 22.4).
- **10 màn chơi theo 9 thành phố lớn của Việt Nam**: Màn 1 là **hướng dẫn chơi** (Hà Nội – Hồ Gươm), Màn 2–9 lần lượt qua 8 thành phố còn lại (Hải Phòng, Huế, Đà Nẵng, Nha Trang, Đà Lạt, Vũng Tàu, TP. Hồ Chí Minh, Cần Thơ), Màn 10 khép lại tại **Hà Nội – Hoàng thành Thăng Long**.
- **Thua** khi HP tường thành về 0. **Thắng** khi sống sót hết turn 20 (hạ Boss ở turn 15 và dọn sạch đợt cuối).

**Điểm khác biệt:**

1. Khắc chế nguyên tố là *điều kiện thắng* chứ không phải chỉ số cộng thêm — chọn sai hệ gần như không phá nổi giáp chuột.
2. Thông tin kẻ địch được công khai **trước** khi chọn tướng → chiến thắng đến từ quyết định chuẩn bị, không phải phản xạ.
3. Giới hạn 4 tướng trên 5 hệ tạo ra bài toán "bỏ hệ nào" ở mọi màn chơi.
4. Rương buff có đồng hồ 30 giây tạo nhịp căng thẳng, không cho phép người chơi treo máy suy nghĩ vô hạn.
5. Mỗi tướng có **2 lần tiến hóa** gắn với số buff đã nhận → người chơi phải quyết định "dồn buff cho 1 tướng để lên hình thái mới" hay "chia đều cho cả đội".
6. Mỗi màn chơi gắn với **một thành phố Việt Nam**: luật sân, Tinh Anh, Boss, kẻ địch mới và bộ hình ảnh – âm thanh đều lấy cảm hứng từ văn hóa địa phương.
7. **Thế giới nhân hóa kể bằng nét vẽ tay:** mèo giữ thành và chuột zombie đều là *nhân vật hoạt hình mặc quần áo người, hở mặt và đuôi* — đọc hệ qua trang phục, đọc vai trò qua dáng đứng, hậu cảnh màu nước Ghibli mang 9 thành phố Việt Nam vào game (mục 22).

---

## 2. Mục tiêu thiết kế & Trụ cột

### 2.1. Trụ cột thiết kế

| Mã | Trụ cột | Diễn giải | Cách thể hiện trong game |
|---|---|---|---|
| P1 | **Khắc chế là vua** | Đúng hệ thì thắng nhanh, sai hệ thì chật vật | Hệ số Ngũ Hành ×1.75 / ×1.15 / ×1.00 / ×0.85 / ×0.65; đòn khắc chế bỏ qua giáp và chặn hồi sinh |
| P2 | **Biết trước để đối phó** | Người chơi không bị úp sọt | Bảng Tình Báo mở đầy đủ 20 turn trước khi chọn tướng; mỗi Phase Chuẩn Bị hiện trước đợt kế tiếp, **vùng xuất quân (Bắc/Giữa/Nam)** và hướng đi dự kiến |
| P3 | **Lựa chọn có giá** | Không thể có tất cả | Chỉ chọn 3/5 tướng ban đầu, tổng tối đa 4 tướng/màn → luôn thiếu ít nhất 1 hệ |
| P4 | **Rương là ngã rẽ build** | Mỗi rương là một quyết định | Rớt rương khi giết chuột; bắt buộc chọn 1/3 buff trong 30 giây, hết giờ hệ thống chọn ngẫu nhiên |
| P5 | **Tường thành là sinh mệnh chung** | Mọi sai lầm đều đổ lên 1 thanh HP | HP tường dùng chung cho toàn sân, không hồi đầy giữa các turn, thua ngay khi về 0 |
| P6 | **Tiến hóa là khoảnh khắc đổi hình** | Dồn buff cho một tướng phải được đền đáp rõ rệt | Buff nâng cấp thứ 4 → Tiến hóa bậc 1; thứ 9 → Tiến hóa bậc 2; đổi ngoại hình + chọn 1 trong 3 buff đặc biệt |
| P7 | **Mỗi thành phố một luật sân** | 10 màn không chỉ khác số liệu mà khác cách chơi | Mỗi màn gắn 1 thành phố VN: 1 luật sân riêng, Tinh Anh/Boss riêng, kẻ địch mới, bộ hình ảnh – âm thanh – tên gọi bản địa (mục 21) |
| P8 | **Thế giới nhân hóa, vẽ tay như truyện tranh (v1.4)** | Mỹ thuật là một phần của lối chơi: nhân vật phải *đọc được* hệ & vai trò, không chỉ để đẹp | Hoạt hình 2D **Don't Starve Together × Ghibli** (nét mực trầm cho nhân vật, màu nước ấm cho hậu cảnh); mèo & chuột **nhân hóa** — đứng thẳng, mặc quần áo người, **lộ mặt + đuôi**; hệ đọc qua màu + biểu tượng ▲✿●◆■ + đạo cụ (mục 22) |

### 2.2. Mục tiêu trải nghiệm (Experience Goals)

- **5 phút đầu:** người chơi hiểu Ngũ Hành, biết cách đọc Bảng Tình Báo và chọn đúng tướng cho turn 1–3.
- **Turn 9:** cảm giác "suýt thua" khi Tinh Anh Thủy xuất hiện — thử thách đầu tiên buộc phải có Thổ Miêu hoặc build đủ mạnh.
- **Turn 15:** cao trào — Boss Chuột Kim Giáp, chỉ Hỏa Miêu khắc chế thực sự hiệu quả.
- **Turn 16–20:** giai đoạn "vét máu" — tường đã mỏng, buff đã chọn, người chơi phải xoay ụ / đổi tướng canh hướng xuất quân hợp lý.
- **Kết thúc:** ít nhất 2–3 lần mở rương có cảm giác "phải chọn cái nào".

### 2.3. Không thuộc phạm vi (Non-goals) của bản thiết kế này

- Không có shop/kinh tế tiền tệ trong màn.
- Không có PvP, không có mạng nhiều người.
- Không có cơ chế tướng mèo bị thương/hồi sinh (mèo không bị chuột tấn công trực tiếp).
- Không có yếu tố thời tiết, địa hình nâng cao.

---

## 3. Vòng lặp chơi (Core Loop)

### 3.1. Sơ đồ tổng

```
[INTRO MÀN] → [BẢNG TÌNH BÁO] → [CHỌN 1–3 TƯỚNG KHỞI ĐẦU]
        │
        ▼
┌───────────────────────────── TURN n = 1 … 20 ─────────────────────────────┐
│                                                                           │
│   PHASE 1 — CHUẨN BỊ  ──►  PHASE 2 — CHIẾN ĐẤU  ──►  PHASE 3 — KẾT TOÁN  │
│   • Xem tình báo turn kế   • Chuột xuất hiện theo đợt  • Mở rương buff    │
│   • Xếp lại tướng (miễn phí)  • Mèo tự đánh, kích chiêu  • Hồi 2% HP tường │
│   • Xem buff đã có         • Tường bị tấn công          • Chuyển turn kế  │
│        ▲                                                       │          │
│        └───────────────────────────────────────────────────────┘          │
│                                                                           │
│   * Triệu hồi tướng: nhận Thẻ Triệu Hồi trong Rương Gỗ (chọn tướng mới)   │
│   * Bất kỳ lúc nào: HP tường ≤ 0 → THUA NGAY                               │
└───────────────────────────────────────────────────────────────────────────┘
        │ (turn 20 kết thúc)
        ▼
[KẾT QUẢ: 1–3 SAO]
```

### 3.2. Vòng lặp turn (chi tiết)

| Phase | Tên | Người chơi làm gì | Thời lượng (v1.2) |
|---|---|---|---|
| 1 | **Chuẩn Bị (rút gọn)** | Liếc tình báo turn kế (hệ, số lượng, vùng xuất quân, Tinh Anh/Boss); kéo–thả tướng giữa **4 slot** trên tường thành nếu muốn (không bắt buộc); bấm **Space / Bắt Đầu Turn** để vào ngay — nếu không bấm, **tự động bắt đầu sau 3 giây** | ≤ 3 giây (bấm là vào ngay) |
| 2 | **Chiến Đấu** | Xem chuột tràn vào sân (đi tự do, không làn); kích hoạt chiêu chủ động (phím 1–4 / chạm chân dung); bật tốc độ 1× / 2× | ~7–12 giây thường · 14–17 giây turn Tinh Anh · 22–28 giây turn Boss |
| 3 | **Kết Toán** | Mở rương rớt trong turn (chọn 1/3, tối đa 30 giây); hồi 2% HP tối đa tường (20 HP); **tự động** chuyển sang turn kế | ~3–4 giây mỗi rương (thao tác), trần 30 giây |

### 3.3. Nhịp căng thẳng (Tension Curve)

```
Áp lực
  ▲                                                        ██ (Boss 15)
  │                                     ██ (Tinh Anh 9)     ██
  │                          ██   ██         ██         ██  ██ ██
  │            ██   ██   ██  ██   ██   ██    ██   ██    ██  ██ ██  ██  ██
  └─────────────────────────────────────────────────────────────────────► Turn
    1   2   3   4   5   6   7   8   9  10  11  12  13  14  15  16 17 18 19 20
        (Khúc 1: Mộc)  (Khúc 2: Thổ)  [Tinh Anh]  (Khúc 3: Hỏa)  [BOSS]  (Khúc 4: Thủy)  (Hỗn hợp)
```

- **Turn 1–3:** hướng dẫn mềm — chuột Mộc, ít, yếu.
- **Turn 4–8:** áp lực giáp — chuột Thổ.
- **Turn 9:** Tinh Anh Thủy (điểm nghẽn 1).
- **Turn 10–14:** chuột Hỏa nhanh, thiêu đốt tường.
- **Turn 15:** Boss Kim Giáp (cao trào).
- **Turn 16–19:** chuột Thủy tái sinh + chuột Kim.
- **Turn 20:** đại quân hỗn hợp 5 hệ (trận cuối).

### 3.4. Ngân sách thời lượng màn chơi — 5–6 phút (v1.2)

> **Mục tiêu thiết kế:** từ lúc mở màn đến màn hình kết quả = **5–6 phút** (300–360 giây) với nhịp chơi bình thường, tính cả Bảng Tình Báo và chọn tướng.

| Hạng mục | Thời gian | Ghi chú |
|---|---|---|
| Bảng Tình Báo + chọn 3 tướng | 25–35 giây | Có "Đội hình gợi ý"; thẻ chi tiết không bắt buộc mở ở các lần chơi sau |
| 20 turn chiến đấu (gồm Chuẩn Bị rút gọn + Kết Toán gộp) | **200–260 giây** | Xem bảng mục tiêu từng nhóm turn bên dưới |
| Mở rương buff (8–14 rương × 3–4 giây) | 24–56 giây | 30 giây/thẻ là **trần AFK**, không tính vào mục tiêu |
| Tiến hóa (0–2 lần × 4–5 giây) | 0–10 giây | Phim 1,2 giây + chọn 1/3 |
| Màn hình kết quả | 4–6 giây | |
| **Tổng** | **253–367 giây ≈ 4,2–6,1 phút → mục tiêu 5–6 phút** | |

**Mục tiêu thời lượng từng nhóm turn:**

| Nhóm turn | Thời lượng turn | Cách đạt (v1.2) |
|---|---|---|
| 1–3 | 7–9 giây | 6–8 chuột · 1 đợt · giãn cách 0,3 giây/con |
| 4–8 | 9–12 giây | 8–13 chuột · 1 đợt |
| **9 — Tinh Anh** | 14–17 giây | Tinh Anh xuất hiện đầu turn ở giữa sân |
| 10–14 | 9–12 giây | 8–13 chuột · 1 đợt |
| **15 — Boss** | 22–28 giây | Boss xuất hiện sau 2 giây · triệu hồi theo mốc HP |
| 16–19 | 10–13 giây | 9–12 chuột · 1 đợt |
| 20 | 13–17 giây | Đại quân 18–22 chuột · 1 đợt |
| **Tổng 20 turn** | **≈ 200–260 giây (3,3–4,3 phút)** | |

**Năm nguyên tắc rút gọn so với v1.1:**

1. **Sân sâu 7 ô** (thay vì 10 ô) → thời gian chuột đi bộ giảm ~30% (mục 4.1).
2. **Mỗi turn chỉ 1 đợt** (trừ T9 và T15 có thêm đợt triệu hồi riêng của địch); giãn cách xuất hiện **0,25–0,35 giây/con**.
3. **Phase Chuẩn Bị ≤ 3 giây, tự động bắt đầu**; Phase Kết Toán tự chuyển turn ngay sau khi xử lý xong rương.
4. **Tốc độ 2× cho phép bật ngay từ turn 1** (tùy chọn) để người chơi chơi lại nhanh hơn.
5. Rương chỉ mở ở Phase Kết Toán, **tối đa 1 rương Gỗ/turn**, không ngắt nhịp chiến đấu.

> Nếu người chơi để nhiều đồng hồ 30 giây của rương hết giờ (AFK), thời lượng có thể vượt 6 phút — đây là **hình phạt AFK**, không tính vào mục tiêu thiết kế.

---

## 4. Cơ chế thủ thành

### 4.1. Bản đồ chiến trường — SÂN MỞ, KHÔNG CHIA LÀN (v1.2 · cập nhật v1.7)

```
  TƯỜNG THÀNH (x = 0)         SÂN MỞ: sâu 7 ô × cao 10 ô (y: 0 → 10)         MÉP XUẤT QUÂN (x = 7)
  BÊN TRÁI MÀN HÌNH                                                           BÊN PHẢI MÀN HÌNH

  ║ SLOT① (y 8,75)  ║                                                     ● ● ●   VÙNG BẮC  (y 7,0–10,0)
  ║                 ║                                                  ╲
  ║ SLOT② (y 6,25)  ║  ◄──────── điểm bất kỳ trên tường ─────────  ● ● ●  ───  VÙNG GIỮA (y 3,5–6,5)
  ║ SLOT③ (y 3,75)  ║                                               ╱
  ║ SLOT④ (y 1,25)  ║                                                     ● ● ●   VÙNG NAM  (y 0,0–3,0)
  ║   HP 1000       ║
  ● = điểm xuất quân ngẫu nhiên (rải dọc mép phải)
  Chuột KHÔNG đi theo làn: mỗi con chọn 1 điểm ngẫu nhiên trên tường rồi đi THẲNG sang trái tới đó
  Tướng mèo xếp 1 hàng trên tường thành bên trái — người chơi chọn 1 trong 4 SLOT ①–④ cho mỗi tướng,
  bắn theo TẦM BẮN THEO CHIỀU SÂU SÂN tới MỤC TIÊU GẦN NHẤT
  (v1.7 đảo hướng so với v1.2: tường bên TRÁI; chuột & Tinh Anh/Boss vào từ bên PHẢI)
  (v1.8 — tầm bắn: Hỏa/Thủy/Kim = 7 ô toàn bản đồ · Mộc = 3,5 ô từ giữa · Thổ = ≈2,3 ô = 1/3 bản đồ)
```

| Thành phần | Thông số (v1.7) |
|---|---|
| Mặt sân | **Sân mở chữ nhật: sâu 7 ô × cao 10 ô**; **không chia làn**; **tường thành ở bên TRÁI — mép xuất quân ở bên PHẢI** |
| Xuất quân | 3 **vùng xuất quân** ở **mép phải** (chỉ là nơi xuất hiện, **không phải làn**): Bắc (y 7–10) · Giữa (y 3,5–6,5) · Nam (y 0–3). Mỗi chuột xuất hiện tại 1 điểm ngẫu nhiên trong vùng của nó rồi **đi sang trái** |
| Đường đi | Mỗi chuột chọn 1 **điểm ngẫu nhiên trên tường** khi xuất hiện rồi **đi thẳng** tới đó (được phép chéo). **Tinh Anh & Boss** xuất phát ở **giữa cạnh phải (y = 5)** và đi thẳng tới **giữa tường (y = 5)** |
| Tường thành | 1 thanh HP dùng chung, tối đa **1000 HP** (Màn 1), dựng ở **mép trái** màn hình. Chuột tấn công tường khi chạm tường (x ≤ 0,5) tại bất kỳ vị trí nào chúng đi tới |
| **Slot tướng** | **4 slot xếp thành 1 hàng dọc trên tường thành bên trái**, cách đều **2,5 ô**, đối xứng qua giữa tường (y = 5): ① (y 8,75) · ② (y 6,25) · ③ (y 3,75) · ④ (y 1,25). *(v1.7 — thay cho 6 "ụ trú" của v1.2)* |
| Đặt tướng | Người chơi **chọn 1 trong 4 slot** cho mỗi tướng (kéo–thả, miễn phí, trong Phase Chuẩn Bị); **mỗi slot chứa tối đa 1 tướng**. **Tối đa 4 tướng ↔ 4 slot**: đủ 4 tướng thì cả 4 slot kín; đội chưa đủ 4 thì còn slot trống |
| Vị trí tướng | Tướng chỉ đứng **trên tường thành**, không bị chuột tấn công |
| Tấn công của tướng | **Tầm bắn theo chiều sâu sân (v1.8):** chuột nằm trong dải `x ≤ tầm` (tầm: Hỏa/Thủy/Kim 7 ô = toàn bản đồ · Mộc 3,5 ô = từ giữa · Thổ ≈2,3 ô = 1/3 bản đồ); tự chọn **mục tiêu gần nhất** (Euclid tới slot) trong dải (mục 4.2) |
| Ngoại lệ "chỉ đi thẳng" | **Rối kim loại của Kim Miêu** luôn đi theo **đường thẳng vuông góc với tường**, hướng **sang phải (+x)** kể từ slot của Kim Miêu (mục 4.2 & 6.2) |
| Va chạm | Nhiều chuột có thể cùng đứng sát tường tại các vị trí khác nhau và cùng đánh tường |

**Không còn "quy tắc làn":** mọi chuột đều có thể bị mọi tướng bắn tới, miễn là nằm trong **dải tầm bắn** của tướng đó. Điều cần canh là **vùng xuất quân (Bắc/Giữa/Nam)** ở mép phải và **độ sâu tầm bắn** của từng tướng (mục 4.2).

### 4.2. Tầm bắn theo chiều sâu sân & quy tắc "mục tiêu gần nhất" (v1.2 · cập nhật v1.8)

- **Hệ tọa độ (v1.7):** tường thành ở `x = 0` (**bên trái màn hình**), mép xuất quân ở `x = 7` (**bên phải màn hình**), chiều cao `y ∈ [0, 10]`; **slot tướng** thứ i có tọa độ `(0, y_i)` với `y = 8,75 · 6,25 · 3,75 · 1,25`. **Chuột di chuyển theo chiều giảm x (từ phải sang trái).**
- **Tầm bắn = dải theo chiều sâu sân (v1.8):** `tầm` là số ô tính từ **mặt tường sang phải (trục x)**; tướng đánh được chuột khi **`x_chuột ≤ tầm`** — **không phụ thuộc y** (tướng đứng trên tường có thể quay bắn dọc theo mặt tường). *(Thay cho "hình tròn quanh slot" của v1.2.)*
- **Quy tắc chọn mục tiêu (giữ nguyên):** trong số chuột nằm trong dải tầm bắn, tướng luôn đánh **chuột GẦN TƯỚNG NHẤT** (khoảng cách Euclid từ slot tới chuột nhỏ nhất). Nếu hòa → chuột xuất hiện trước.
  - Vì tướng đứng ngay trên tường, "gần tướng nhất" thường cũng là "đang áp sát tường nhất" → tướng tự ưu tiên chuột sắp chạm tường, đúng vai trò thủ thành.
  - **Không còn khóa theo làn:** một tướng có thể bắn chuột ở cả phía trên lẫn phía dưới.

| Tướng | Tầm (chiều sâu sân) | Mức phủ | Hình thức tấn công |
|---|---|---|---|
| Hỏa Miêu — cung tên lửa | **7 ô — TOÀN BẢN ĐỒ** | Toàn sân: chuột vừa xuất hiện ở mép phải đã vào tầm | Đơn mục tiêu, ưu tiên gần nhất |
| Thủy Miêu — tia nước | **7 ô — TOÀN BẢN ĐỒ** | Toàn sân | Tia nước từ slot xuyên qua mục tiêu tới hết tầm (7 ô) |
| Kim Miêu — rối kim loại | **7 ô — TOÀN BẢN ĐỒ** (tia rối dài 7 ô) | Toàn bộ hàng của slot (dải ngang 7 ô) | Rối đi thẳng vuông góc với tường (sang phải), **không đổi hướng** |
| Mộc Miêu — dây leo | **3,5 ô — TỪ GIỮA BẢN ĐỒ** | Nửa sân sát tường: chuột phải vượt qua giữa bản đồ mới bị đánh | Dây leo trồi lên tại chân mục tiêu, trói chân |
| Thổ Miêu — ném đá | **≈2,3 ô — 1/3 BẢN ĐỒ** (ngắn nhất) | 1/3 sân sát tường | Đá nổ AoE bán kính 1 ô |

**Vì sao đổi tầm bắn (v1.8)?** Chia vai rõ theo **3 nấc chiều sâu** của sân 7 ô:

- **Nấc 1 — Toàn bản đồ (7 ô):** **Hỏa Miêu, Thủy Miêu, Kim Miêu** đánh được chuột ngay khi vừa xuất hiện ở mép phải → nhóm "tầm xa" dọn đàn từ xa.
- **Nấc 2 — Từ giữa bản đồ (3,5 ô):** **Mộc Miêu** chỉ kích hoạt khi chuột vào **nửa sân sát tường** → mạnh ở vai trò giữ chân + hồi tường, không "bắn tỉa" từ xa.
- **Nấc 3 — 1/3 bản đồ (≈2,3 ô):** **Thổ Miêu** ngắn nhất, chỉ đánh chuột trong **1/3 sân sát tường**; bù lại Thổ có AoE, hộ thành (Thành Lũy/Thạch Giáp) và `Địa Trấn` (bán kính 3 ô quanh slot, **không phụ thuộc tầm**).

- **Ảnh hưởng của việc chọn slot (v1.8):** vì tầm tính theo chiều sâu nên **mọi slot phủ cùng độ sâu**; slot vẫn quan trọng vì: (1) **Kim Miêu** — tia rối đi đúng hàng của slot; (2) **thứ tự ưu tiên "gần tướng nhất"** — tướng ở slot ①/④ ưu tiên chuột nửa trên/dưới sân, slot ②/③ ưu tiên chuột gần giữa tường (nơi Tinh Anh/Boss đi vào); (3) hướng tia nước/tên xuyên qua mục tiêu. Người chơi nên đặt tướng chủ lực và tướng tầm ngắn (Mộc, Thổ) ở hướng có nhiều chuột nhất.
- **Ngoại lệ "chỉ đi thẳng" — Rối kim loại:** rối xuất hiện tại slot của Kim Miêu, đi theo **tia vuông góc với tường** (hướng **sang phải, +x**) dài tối đa **7 ô** (toàn bản đồ), tốc **2,5 ô/s**; rối chỉ trúng chuột có khoảng cách tới đường tia ≤ **0,5 ô**. Vì chuột đi chéo, rối có thể **trượt** nếu chuột lệch khỏi hàng → người chơi phải chọn slot và canh đúng hàng.
- **Bán kính AoE:** tính theo ô theo mọi hướng (không còn khái niệm "làn kề"). Ví dụ Đá nổ bán kính 1 ô trúng mọi chuột trong vòng 1 ô quanh mục tiêu chính, bất kể chúng đến từ hướng nào.
- **Di chuyển miễn phí:** trong Phase Chuẩn Bị (≤ 3 giây), kéo–thả tướng sang bất kỳ **slot nào trong 4 slot** (mỗi slot 1 tướng), không tốn tài nguyên. Đổi chỗ 2 tướng bằng cách kéo tướng này thả vào slot của tướng kia (tự hoán đổi).
- **Gợi ý hiển thị (v1.8):** khi kéo tướng, game vẽ **dải tầm bắn** (xanh: dải dọc từ mặt tường tới `x = tầm`, phủ hết chiều cao sân); với Kim Miêu vẽ thêm **tia rối thẳng** (vàng) dài 7 ô. Vùng xuất quân turn kế hiện mũi tên mờ.
- **Trần tầm = 7 ô (toàn bản đồ) & buff tầm (v1.8):** `gen_tam_xa` (+0,5 ô mỗi tầng, tối đa 2 tầng) cộng thật cho tướng có tầm < 7 ô (**Mộc, Thổ**); **phần vượt trần 7 ô chuyển thành +4% sát thương cho mỗi 0,5 ô** cho tướng đó (nên **Hỏa/Thủy/Kim** nhận +4% / +8% sát thương thay vì tầm). Buff `thuy_tam_xa` cũ **được thay bằng `thuy_tia_nhanh`** (giảm nhịp bắn tia nước — mục 12.3) vì Thủy Miêu đã toàn bản đồ.

### 4.3. Tấn công tường thành

- Chuột ở chân tường (x ≤ 0,5) tấn công theo nhịp đánh của loại chuột (xem mục 7): mỗi đòn trừ HP tường theo **Sát thương lên tường (WDM)**.
- Các nguồn giảm sát thương lên tường:
  - Thổ Miêu bị động **Thành Lũy**: −10% (nếu Thổ Miêu đang có mặt trên chiến trường).
  - Buff `wall_gach_da` **Gạch Đá Kiên Cố**: −10% mỗi tầng (tối đa 3 tầng).
  - Công thức: `WDM_thực = WDM_loại × (1 − 0.10×có_Thổ_Miêu) × (1 − 0.10×tầng_gach_da)`.
- Một số kỹ năng của chuột (Thiêu Đốt, Chấn Động Thành, Đục Tường) ghi rõ nếu bỏ qua giảm sát thương.

### 4.4. Hồi phục tường

| Nguồn hồi | Giá trị | Thời điểm |
|---|---|---|
| Hồi tự nhiên | **+2% HP tối đa** (20 HP ở Màn 1) | Cuối mỗi turn, tại Phase Kết Toán |
| Mộc Miêu — Hồi Sinh Chi Lộ | 8% HP tối đa (80 HP), hồi chiêu 20 giây | Bất kỳ lúc nào trong Phase Chiến Đấu |
| Thổ Miêu — Thạch Giáp | Lá chắn 4% HP tối đa (40 HP), nhịp 8 giây | Tự động trong Phase Chiến Đấu |
| Buff | Gia Cố Tường Thành, Sửa Chữa Khẩn Cấp, Chuẩn Bị Kỹ Lưỡng… | Khi nhận buff / đầu turn |

- HP tường **không vượt quá HP tối đa**. Lá chắn (shield) hấp thụ sát thương trước HP và không hồi lại.
- HP tường không đặt lại giữa các turn.

### 4.5. Chiêu chủ động & điều khiển trong Chiến Đấu

- Mỗi tướng có **1 kỹ năng bị động** (tự kích hoạt) và **1 kỹ năng chủ động** (người chơi kích hoạt).
- Chiêu chủ động: hồi chiêu tính bằng giây thực; **được nạp sẵn (ready) khi bắt đầu mỗi turn**.
- Phím tắt: `1`–`4` cho 4 tướng theo thứ tự đội hình; trên mobile: chạm chân dung tướng ở thanh dưới.
- Tùy chọn **Tự động dùng chiêu** (chế độ dễ tiếp cận), mặc định TẮT.
- Tốc độ trận đấu: `1×` / `2×` (không ảnh hưởng đồng hồ 30 giây của rương — mục 11.4).
- Tạm dừng (`Esc`): dừng toàn bộ trận đấu; **không** mở tạm dừng khi đang có modal rương.

### 4.6. Điều kiện kết thúc turn

- Turn kết thúc khi **toàn bộ chuột của turn đã bị tiêu diệt** (kể cả chuột triệu hồi của Boss).
- Không có giới hạn thời gian trong turn; nếu chuột tới cổng mà không chết, chúng tiếp tục đánh tường đến khi bị hạ → turn không thể kết thúc.
- Nếu HP tường ≤ 0 ở bất kỳ thời điểm nào → thua ngay lập tức (không mở rương, không qua turn sau).

### 4.7. Từ điển hiệu ứng khống chế & trạng thái

| Hiệu ứng | Ký hiệu | Tác dụng | Nguồn tiêu biểu |
|---|---|---|---|
| **Trói** (root) | `Trói` | Không di chuyển được; **vẫn tấn công tường nếu đang ở chân tường**; không ảnh hưởng tốc đánh | Dây leo của Mộc Miêu |
| **Choáng** (stun) | `Choáng` | Không di chuyển, **không tấn công**, không bị đẩy lùi | Rối kim loại của Kim Miêu, Địa Trấn |
| **Đóng Băng** (freeze) | `Đóng Băng` | Không di chuyển, không tấn công; nhận thêm sát thương từ `Hàn Khí` | Băng Hà, Sóng Lạnh của Thủy Miêu |
| **Làm chậm** (slow) | `Ướt`, `Chậm` | Giảm % tốc di chuyển (không cộng dồn quá 60%; lấy giá trị cao nhất) | Tia nước, Đá nổ, Địa Trấn |
| **Thiêu Đốt** (burn) | `Thiêu Đốt` | Sát thương theo thời gian lên chuột (không phải lên tường) | Cung tên lửa, Tên Lửa Lớn, Mưa Tên Lửa |
| **Đẩy lùi** (knockback) | — | Đẩy chuột lùi ra xa tường 1 ô (không đẩy quá mép xuất quân); chuột đang ở chân tường sẽ rời khỏi tường | Địa Trấn của Thổ Miêu |
| **Lá chắn tường** (shield) | — | Hấp thụ sát thương lên tường trước khi trừ HP; không cộng dồn quá 1 lớp | Thạch Giáp của Thổ Miêu |

- Chuột **miễn nhiễm** từng loại khống chế được ghi rõ ở từng kẻ địch (ví dụ Tinh Anh `Thân Thủy` miễn `Trói` và `Đóng Băng`).
- Chuột bị `Choáng`/`Đóng Băng` đang ở chân tường **ngừng tấn công tường** → đây là chìa khóa để Thổ Miêu/Kim Miêu/Thủy Miêu "khóa cổng".

---

## 5. Hệ thống Ngũ Hành tương khắc

### 5.1. Chu trình Sinh – Khắc

```
        TƯƠNG SINH (vòng ngoài, chiều kim đồng hồ)          TƯƠNG KHẮC (ngôi sao 5 cánh)
                 Kim ──► Thủy ──► Mộc ──► Hỏa ──► Thổ ──► Kim
                 Kim ───────► Mộc
                 Mộc ───────► Thổ
                 Thổ ───────► Thủy
                 Thủy ──────► Hỏa
                 Hỏa ───────► Kim
```

- **Tương khắc (khắc chế):** Kim khắc Mộc · Mộc khắc Thổ · Thổ khắc Thủy · Thủy khắc Hỏa · Hỏa khắc Kim.
- **Tương sinh (hỗ trợ):** Kim sinh Thủy · Thủy sinh Mộc · Mộc sinh Hỏa · Hỏa sinh Thổ · Thổ sinh Kim.

### 5.2. Bảng hệ số sát thương đầy đủ (Tướng tấn công × Chuột phòng thủ)

| Tướng ↓ \ Chuột → | **Kim** | **Mộc** | **Thủy** | **Hỏa** | **Thổ** |
|---|---|---|---|---|---|
| **Kim** (Kim Miêu) | 1.00 | **1.75** ⚔ | 0.85 | 0.65 | 1.15 |
| **Mộc** (Mộc Miêu) | 0.65 | 1.00 | 1.15 | 0.85 | **1.75** ⚔ |
| **Thủy** (Thủy Miêu) | 1.15 | 0.85 | 1.00 | **1.75** ⚔ | 0.65 |
| **Hỏa** (Hỏa Miêu) | **1.75** ⚔ | 1.15 | 0.65 | 1.00 | 0.85 |
| **Thổ** (Thổ Miêu) | 0.85 | 0.65 | **1.75** ⚔ | 1.15 | 1.00 |

**Quy tắc sinh bảng (dùng để kiểm tra khi thêm hệ mới):**

| Quan hệ | Điều kiện | Hệ số | Ghi chú |
|---|---|---|---|
| **Khắc chế** ⚔ | Tướng khắc hệ của chuột | **×1.75** | Kích hoạt hiệu ứng "Khắc Chế" (5.3) |
| **Được sinh** | Chuột sinh ra hệ của tướng | **×1.15** | "Địch tiếp sức cho ta" |
| **Cùng hệ** | Cùng nguyên tố | **×1.00** | Trung tính |
| **Sinh ra địch** | Tướng sinh ra hệ của chuột | **×0.85** | "Ta tiếp sức cho địch" |
| **Bị khắc** | Chuột khắc hệ của tướng | **×0.65** | Hình phạt nặng nhất |

> Kiểm chứng đối xứng: Kim Miêu đánh chuột Mộc ×1.75 ⇔ Mộc Miêu đánh chuột Kim ×0.65. Kim sinh Thủy → Kim Miêu đánh chuột Thủy ×0.85 ⇔ Thủy Miêu đánh chuột Kim ×1.15. Bảng đối xứng hoàn toàn.

### 5.3. Hiệu ứng "Khắc Chế" ⚔

Khi một đòn đánh có hệ số **×1.75** (khắc chế), ngoài sát thương nó còn kích hoạt:

| Hiệu ứng | Mô tả |
|---|---|
| **Bỏ qua giáp** | Bỏ qua hoàn toàn đặc tính giảm sát thương của chuột Thổ (`Da Đá`, −20%), chuột Kim (`Giáp Kim`, −25%) và Boss (`Kim Giáp`, −30%) |
| **Chặn hồi sinh** | Nếu đòn khắc chế là đòn kết liễu Tinh Anh/Boss → mục tiêu **không thể hồi sinh** (`Xác Sống`) |
| **Ngắt tái sinh** | Chuột Thủy bị đòn khắc chế (Thổ) không hồi HP trong **4 giây** kể từ đòn đó |
| **Dấu ấn Khắc Chế** | Hiển thị biểu tượng ⚔ và số sát thương màu vàng trên đầu chuột trong 1 giây |

### 5.4. "Điểm khắc chế" dùng cho Bảng Tình Báo

`Điểm khắc chế của tướng X = Σ (số chuột thuộc hệ bị X khắc chế) × trọng số`

- Trọng số: chuột thường ×1, Tinh Anh ×15, Boss ×40.
- Màn 1 (mục 8):

| Tướng | Khắc chế hệ | Số chuột thường bị khắc chế | Điểm khắc chế | Turn xuất hiện hệ đó |
|---|---|---|---|---|
| Kim Miêu | Mộc | 57 | 57 | 1–3, 5, 7–9, 19–20 |
| Mộc Miêu | Thổ | 50 | 50 | 3–8, 14, 20 |
| Thủy Miêu | Hỏa | 50 | 50 | 10–15, 18, 20 |
| Thổ Miêu | Thủy | 50 | 50 + 15 = **65** (có Tinh Anh Thủy) | 9, 12–14, 16–19 |
| Hỏa Miêu | Kim | 20 | 20 + 40 = **60** (có Boss Kim) | 15, 19 |

> Điểm khắc chế chỉ là chỉ dẫn trang bị cho người chơi, **không** bắt buộc; UI hiện con số này trên thẻ tướng ở màn chọn đội.

---

## 6. 5 tướng Mèo

### 6.1. Bảng tổng quan

Tất cả tướng **đứng trên tường thành**, tự nhắm **mục tiêu gần nhất** trong **tầm bắn theo chiều sâu sân** (v1.8 — mục 4.2) và tấn công theo **hình thức riêng**:

| # | Tướng | Hệ | Hình thức tấn công | Kiểu | ATK | Nhịp | Tầm (chiều sâu sân, v1.8) | Khống chế kèm theo | Khắc chế | Bị khắc | DPS thô* |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | **Thiết Trảo Kim Miêu** | Kim | Gọi **rối kim loại** đi thẳng, chạm chuột thì vỡ | Triệu hồi | 40 | 2.0s (1 rối) | **7 ô — TOÀN BẢN ĐỒ** (tia rối 7 ô) | `Choáng` 0.6s | Mộc | Hỏa | ~24 |
| 2 | **Sinh Linh Mộc Miêu** | Mộc | Triệu hồi **dây leo** trồi lên, trói chân | AoE nhỏ | 28 | 1.8s | **3,5 ô — TỪ GIỮA BẢN ĐỒ** | `Trói` 0.8s | Thổ | Kim | ~15.6 |
| 3 | **Băng Lãnh Thủy Miêu** | Thủy | Bắn **tia nước** xuyên qua mục tiêu | Xuyên | 34 | 1.3s | **7 ô — TOÀN BẢN ĐỒ** | `Ướt` (chậm 25%) + `Đóng Băng` | Hỏa | Thổ | 26.2 / mục tiêu |
| 4 | **Lôi Hỏa Miêu** | Hỏa | Bắn **cung tên lửa** vào mục tiêu gần nhất | Đơn | 52 | 1.4s | **7 ô — TOÀN BẢN ĐỒ** | `Thiêu Đốt` | Kim | Thủy | ~47 |
| 5 | **Nham Thạch Thổ Miêu** | Thổ | **Ném đá tảng** nổ AoE | AoE | 30 | 1.6s | **≈2,3 ô — 1/3 BẢN ĐỒ** (ngắn nhất) | `Chậm` + đẩy lùi (chủ động) | Thủy | Mộc | ~18.8 |

\* DPS thô = DPS đã tính bị động, **chưa** nhân hệ số Ngũ Hành. Khi khắc chế, nhân thêm ×1.75.

> **Lưu ý thiết kế (v1.2 · cập nhật v1.7–v1.8):** Tướng **chỉ đứng trên tường thành**, **xếp 1 hàng ở phía bên trái với 4 slot ①–④** (người chơi chọn 1 trong 4 slot cho mỗi tướng — mục 4.1); **tầm bắn là dải theo chiều sâu sân (v1.8): Hỏa/Thủy/Kim 7 ô toàn bản đồ · Mộc 3,5 ô từ giữa · Thổ ≈2,3 ô = 1/3 bản đồ**; tướng tự chọn **mục tiêu gần nhất** trong dải — **riêng rối kim loại của Kim Miêu chỉ đi thẳng** theo tia vuông góc với tường (hướng sang phải). Mỗi tướng gồm: **1 đòn đánh (hình thức riêng) + 1 bị động + 1 chủ động + 2 bậc tiến hóa** (mục 6.8).

> **Lưu ý tạo hình (v1.4):** Cả 5 tướng đều là **mèo nhân hóa** — đứng thẳng bằng hai chân sau, **mặc quần áo như con người** (áo, quần/váy, giáp, khăn, mũ hở mặt), **mặt mèo và đuôi luôn lộ ra ngoài** (quy tắc H1–H9, mục 22.3). Dòng *"Ngoại hình (nhân hóa)"* trong bảng 6.2–6.6 mô tả trang phục **hình thái gốc**; trang phục 2 bậc tiến hóa ở mục 6.8 và 22.4.

> **Giới tính đội hình (v1.5):** **Mộc Miêu** và **Thủy Miêu** là **nữ**; **Kim Miêu**, **Hỏa Miêu** và **Thổ Miêu** là **nam** (tỉ lệ 2 nữ – 3 nam). Giới tính **không ảnh hưởng chỉ số** — chỉ thể hiện qua tạo hình (dáng, trang phục, phụ kiện), tên gọi hình thái tiến hóa và xưng hô trong text UI (mục 22.3 H8, 22.4).

**Giống mèo của 5 tướng (v1.6 — 5 giống mèo cảnh phổ biến tại Việt Nam):**

| Tướng | Giống mèo | Đặc điểm nhận dạng | Hợp với hệ vì |
|---|---|---|---|
| **Kim Miêu** | **Anh lông ngắn** (British Shorthair) | thân tròn đầy, vai rộng, má bầu, tai nhỏ đầu tròn, lông ngắn dày **xanh xám**, mắt tròn **màu đồng**, đuôi dày | màu xám thép + mắt đồng; dáng đầy đặn kiểu thợ rèn/chiến binh |
| **Mộc Miêu** | **Mèo ta — mèo mướp Việt Nam** | thân thon gọn, tai nhỏ dựng, lông **mướp vằn** phối sắc xanh rêu, mắt vàng lục, đuôi dài thon | giống bản địa, dân dã; vằn lông như gân lá – dây leo |
| **Thủy Miêu** | **Ba Tư** (Persian) | lông dài mượt **trắng**, mũi tẹt ngắn, mắt tròn **xanh ngọc**, tai nhỏ, đuôi lông xù | trắng + mắt xanh biển; lông dài mềm như sóng nước |
| **Hỏa Miêu** | **Mỹ lông ngắn** (American Shorthair) | thân cơ bắp, chân chắc, đầu hơi vuông, mõm rõ, lông ngắn **cam**, mắt vàng | màu cam lửa; dáng nhanh nhẹn kiểu cung thủ |
| **Thổ Miêu** | **Munchkin** (mèo chân ngắn) | **bốn chân ngắn** đặc trưng, thân dài chắc, lông **nâu đất**, mắt tròn, đuôi dài vừa | dáng thấp chắc như tảng đá; màu đất – nham thạch |

> **Nguyên tắc (v1.6):** giống mèo chỉ là **nguồn cảm hứng tạo hình** (không ảnh hưởng chỉ số, không ràng buộc cơ chế); **đặc trưng giống phải đọc được** qua tai – mõm – lông – đuôi và **giữ nguyên qua cả 3 bậc tiến hóa** (mục 22.3 H9). Màu lông luôn phối theo **màu hệ** (22.2) để nhận diện tức thì.

---

### 6.2. Kim Miêu — *Thiết Trảo Kim Miêu* (Kim hệ) — **Rối kim loại**

| Thuộc tính | Giá trị |
|---|---|
| Hệ | **Kim** (khắc Mộc, sinh Thủy) |
| Giống mèo (v1.6) | **Mèo Anh lông ngắn** (British Shorthair) — thân tròn đầy, vai rộng, má bầu, tai nhỏ đầu tròn, lông ngắn dày **xanh xám**, mắt tròn **màu đồng**, đuôi dày chóp tròn |
| Giới tính (v1.5) | **Nam** — dáng vai rộng, thân vuông kiểu thợ rèn/chiến binh; text UI xưng *"chú"* |
| Ngoại hình (nhân hóa, v1.4) | **Mèo Anh lông ngắn xám xanh** **đứng thẳng, dáng thợ rèn**: áo gi-lê da nâu, tạp dề da, giáp vai đồng, găng hở ngón, khăn quấn cổ; **mặt mèo lộ rõ** (má bầu, mắt đồng), đuôi dày quấn một vòng xích đồng nhỏ (chi tiết mục 22.4) |
| Hình thức tấn công | Gọi **rối kim loại** tại slot của mình; rối đi **thẳng vuông góc với tường** (sang phải) |
| Vai trò | Khống chế choáng liên tục, sát thương đơn mục tiêu |
| ATK / Nhịp / Tầm | 40 / 2.0 giây (1 rối) / **7 ô — toàn bản đồ** (tia rối thẳng 7 ô) |

**Đòn đánh — Rối Kim Loại**
Mỗi **2.0 giây** gọi 1 rối kim loại ngay tại slot của mình (tối đa **3 rối** cùng lúc). Rối đi theo **tia vuông góc với tường hướng sang phải**, dài tối đa **7 ô** (toàn bản đồ), tốc độ **2.5 ô/s**; khi có chuột nằm cách đường tia ≤ 0.5 ô: gây **100% ATK (40)** sát thương Kim và **choáng 0.6 giây**, rồi vỡ vụn. Rối tự vỡ sau khi đi hết 7 ô (2.8 giây) nếu không trúng chuột.
→ Đây là **ngoại lệ duy nhất** của luật "mục tiêu gần nhất": rối **không đổi hướng**, nên chuột đi chéo có thể lọt qua khe giữa các tia.

**Bị động — Rối Chủ Lực**
Mỗi con rối thứ **3** là **Rối Vàng**: gây **160% ATK**, choáng **1.2 giây**; khi vỡ gây thêm **50% ATK** lan sang 2 chuột gần nhất.

**Chủ động — Đội Rối Kim Loại** (hồi chiêu **15 giây**)
Triệu hồi ngay **3 rối** (có thể vượt giới hạn 3 rối tạm thời), mỗi rối gây **120% ATK** và choáng **0.8 giây**.

**Vai trò chiến thuật:** "Khóa cổng" bằng choáng (chuột bị choáng ở chân tường ngừng đánh tường). Sát thương Kim khắc chuột Mộc. Vì rối **chỉ đi thẳng**, Kim Miêu mạnh nhất khi đặt ở slot mà vùng xuất quân đông chuột sẽ **cắt ngang tia rối**.

**Gợi ý:** chọn **slot ② hoặc ③** (gần giữa tường) khi vùng Giữa nhiều chuột; chọn **slot ① hoặc ④** khi chuột dồn về vùng Bắc/Nam. **Nhận xét:** Kim Miêu là ứng viên *dễ bị bỏ* nhất ở Màn 1 (chuột Mộc chỉ mạnh ở 2 đầu trận) — nhưng ở các màn sau (Màn 3, Màn 6, Màn 8…) nó là tướng khắc chế chủ lực.

---

### 6.3. Mộc Miêu — *Sinh Linh Mộc Miêu* (Mộc hệ) — **Dây leo trói chân**

| Thuộc tính | Giá trị |
|---|---|
| Hệ | **Mộc** (khắc Thổ, sinh Hỏa) |
| Giống mèo (v1.6) | **Mèo ta — mèo mướp Việt Nam** — thân thon gọn, chân thanh, tai nhỏ dựng, lông **mướp vằn** phối sắc xanh rêu, mắt vàng lục, đuôi dài thon |
| Giới tính (v1.5) | **Nữ** — dáng mảnh, mềm, đường nét trang phục uyển chuyển; text UI xưng *"cô"* |
| Ngoại hình (nhân hóa, v1.4) | **Mèo mướp ta (lông vằn xanh rêu)** **đứng thẳng, dáng thôn dã**: áo bà ba vải thô màu rêu, quần ống rộng, khăn rằn quấn cổ, giỏ lá sau lưng; **mặt mèo lộ rõ**, đuôi dài thon buộc dây leo có lá (chi tiết mục 22.4) |
| Hình thức tấn công | Triệu hồi **dây leo** trồi lên dưới chân chuột |
| Vai trò | Trói chân, hồi tường, sát thương AoE nhỏ |
| ATK / Nhịp / Tầm | 28 / 1.8 giây / **3,5 ô — từ giữa bản đồ** (gần nhất) |

**Đòn đánh — Dây Leo Trói Chân**
Mỗi **1.8 giây**, dây leo trồi lên tại vị trí chuột gần tướng nhất trong tầm: gây **100% ATK (28)** sát thương Mộc cho mục tiêu và mọi chuột trong bán kính **1 ô** quanh mục tiêu, gây `Trói` **0.8 giây** (không di chuyển).

**Bị động — Gai Siết**
Mỗi lần dây leo thứ **4** siết chặt: gây **150% ATK**, `Trói` **1.5 giây**, bán kính **1.5 ô**.

**Chủ động — Hồi Sinh Chi Lộ** (hồi chiêu **20 giây**)
Hồi ngay **8% HP tối đa của tường thành** (80 HP ở Màn 1).

**Vai trò chiến thuật:** Nguồn hồi tường duy nhất trong trận (ngoài hồi tự nhiên 20 HP/turn) và là tướng giữ chân: dây leo ghim chuột trong vùng bắn của đồng đội (dây leo không gây sát thương lớn nhưng `Trói` khiến chuột không thể tiến tới cổng). Khắc chuột **Thổ** (`Da Đá` bị bỏ qua bởi đòn Mộc).

**Gợi ý:** đặt gần vùng xuất quân có Thử Tặc/chuột nhanh để giữ chân, hoặc nơi nhiều chuột Thổ. Tầm **3,5 ô** nghĩa là Mộc Miêu chỉ **kích hoạt khi chuột đã vượt qua giữa bản đồ** (nửa sân sát tường) — dùng Mộc Miêu như lớp chốt thứ hai, không phải lớp bắn tỉa. **Không nên** bỏ Mộc Miêu ở các màn có nhiều chuột Thổ (Màn 3, Màn 6, Màn 8…).

---

### 6.4. Thủy Miêu — *Băng Lãnh Thủy Miêu* (Thủy hệ) — **Tia nước**

| Thuộc tính | Giá trị |
|---|---|
| Hệ | **Thủy** (khắc Hỏa, sinh Mộc) |
| Giống mèo (v1.6) | **Mèo Ba Tư** (Persian) — lông dài mượt **trắng**, mũi tẹt ngắn, mắt tròn **xanh ngọc**, tai nhỏ, đuôi lông xù |
| Giới tính (v1.5) | **Nữ** — dáng thanh, mảnh, đường nét mềm; text UI xưng *"cô"* |
| Ngoại hình (nhân hóa, v1.4) | **Mèo Ba Tư trắng** **đứng thẳng, dáng thanh**: áo sơ mi xanh nhạt xắn tay, quần ngắn, khăn xanh quàng cổ, ủng nước thấp; **mặt mèo lộ rõ** (mũi tẹt, mắt xanh ngọc), đuôi lông xù buộc dải lụa xanh (chi tiết mục 22.4) |
| Hình thức tấn công | Bắn **tia nước** xuyên qua mục tiêu gần nhất |
| Vai trò | Dọn đám đông, làm chậm, đóng băng |
| ATK / Nhịp / Tầm | 34 / 1.3 giây / **7 ô — toàn bản đồ** |

**Đòn đánh — Tia Nước**
Mỗi **1.3 giây** phóng một tia nước từ tướng, xuyên qua mục tiêu gần nhất tới hết tầm (**7 ô** — tới sát mép xuất quân): **mọi chuột nằm trên đường tia** (cách đường tia ≤ 0.5 ô) nhận **100% ATK (34)** sát thương Thủy và bị `Ướt` (làm chậm 25% trong 2 giây).

**Bị động — Sóng Lạnh**
Mỗi tia nước thứ **3** đóng băng (`Đóng Băng` **0.8 giây**) chuột gần tướng nhất trong tầm.

**Chủ động — Băng Hà** (hồi chiêu **16 giây**)
Đóng băng **toàn bộ chuột trong tầm bắn (7 ô — toàn sân)** của Thủy Miêu trong **2.5 giây** (không di chuyển, không tấn công) và gây **150% ATK** lên mỗi mục tiêu.

**Vai trò chiến thuật:** Sát thương theo **đường tia** — tia nước xuyên qua mục tiêu có thể trúng thêm các chuột nằm trên cùng hướng. Khắc chuột **Hỏa**; Băng Hà khóa cứng cả vùng tầm bắn, đặc biệt mạnh khi chuột đã dồn sát tường.

**Gợi ý:** đặt gần vùng xuất quân đông chuột hoặc nhiều Thử Tặc để phát huy xuyên tia. **Không nên** bỏ Thủy Miêu ở các màn có chuột Hỏa.

---

### 6.5. Hỏa Miêu — *Lôi Hỏa Miêu* (Hỏa hệ) — **Cung tên lửa**

| Thuộc tính | Giá trị |
|---|---|
| Hệ | **Hỏa** (khắc Kim, sinh Thổ) |
| Giống mèo (v1.6) | **Mèo Mỹ lông ngắn** (American Shorthair) — thân cơ bắp, chân chắc, đầu hơi vuông, mõm rõ, lông ngắn **cam**, mắt vàng |
| Giới tính (v1.5) | **Nam** — dáng vươn cao, vai gọn chắc kiểu cung thủ; text UI xưng *"chú"* |
| Ngoại hình (nhân hóa, v1.4) | **Mèo Mỹ lông ngắn màu cam** **đứng thẳng, dáng vươn**: áo da ngắn tay viền chỉ vàng, khăn đỏ quấn cổ, ống quần quấn vải, bao tên sau lưng; **mặt mèo lộ rõ** (mõm vuông, mắt vàng), chóp đuôi có búi lửa nhỏ (chi tiết mục 22.4) |
| Hình thức tấn công | Bắn **cung tên lửa** vào mục tiêu gần nhất trong tầm |
| Vai trò | Sát thương bùng nổ, sát thủ Boss |
| ATK / Nhịp / Tầm | **52** / 1.4 giây / **7 ô — toàn bản đồ** (xa nhất, cùng Thủy Miêu & Kim Miêu) |

**Đòn đánh — Cung Tên Lửa**
Mỗi **1.4 giây** bắn 1 mũi tên lửa vào chuột gần tướng nhất trong tầm, gây **100% ATK (52)** sát thương Hỏa.

**Bị động — Mũi Tên Rực Lửa**
Mỗi mũi tên thứ **3** là **Tên Lửa Lớn**: gây **160% ATK** và gây `Thiêu Đốt` **5% ATK mỗi giây** trong **3 giây**.

**Chủ động — Mưa Tên Lửa** (hồi chiêu **18 giây**)
Bắn **6 mũi tên lửa** xuống vùng bán kính **2 ô** có nhiều chuột nhất trong tầm (hòa → vùng gần tướng hơn): mỗi mũi gây **120% ATK** và gây `Thiêu Đốt`.

**Vai trò chiến thuật:** **Tầm toàn bản đồ** (cùng Thủy Miêu, Kim Miêu) nên bắt đầu bắn ngay từ lúc chuột xuất hiện; ATK cao nhất, là tướng chủ lực diệt **Boss Kim** (chỉ Hỏa khắc Kim mới bỏ qua `Kim Giáp` −30%). Cũng mạnh ở các turn chuột Kim.

**Gợi ý:** đặt ở **slot ② hoặc ③** (gần giữa tường — nơi Tinh Anh/Boss đi vào) hoặc lệch về phía vùng xuất quân nhiều chuột Kim (Bắc → slot ①, Nam → slot ④). Nếu thiếu Hỏa Miêu, Boss Kim chỉ nhận 70% sát thương và vẫn hồi sinh được.

---

### 6.6. Thổ Miêu — *Nham Thạch Thổ Miêu* (Thổ hệ) — **Ném đá**

| Thuộc tính | Giá trị |
|---|---|
| Hệ | **Thổ** (khắc Thủy, sinh Kim) |
| Giống mèo (v1.6) | **Mèo Munchkin** (mèo chân ngắn) — **bốn chân ngắn** đặc trưng, thân dài chắc, lông **nâu đất**, mắt tròn, đuôi dài vừa |
| Giới tính (v1.5) | **Nam** — dáng thấp, chắc, vai u kiểu thợ mỏ; text UI xưng *"chú"* |
| Ngoại hình (nhân hóa, v1.4) | **Mèo Munchkin nâu đất** **đứng thẳng, dáng thấp chắc**: áo ghi-lê thợ mỏ nâu đất, quần bảo hộ, khăn quấn cổ, balo đá nhỏ sau lưng; **mặt mèo lộ rõ**, đuôi ngoe nguẩy đeo vòng đá (chi tiết mục 22.4) |
| Hình thức tấn công | **Ném đá tảng** nổ AoE |
| Vai trò | AoE, hộ thành, đẩy lùi |
| ATK / Nhịp / Tầm | 30 / 1.6 giây / **≈2,3 ô — 1/3 bản đồ** (ngắn nhất) |

**Đòn đánh — Ném Đá**
Mỗi **1.6 giây** ném 1 tảng đá vào chuột gần tướng nhất trong tầm; đá vỡ gây **100% ATK (30)** sát thương Thổ cho mục tiêu và mọi chuột trong bán kính **1 ô** quanh mục tiêu.

**Bị động — Thành Lũy**
- Khi Thổ Miêu có mặt trên chiến trường, tường thành nhận **ít hơn 10% sát thương**.
- Mỗi **8 giây** tạo **lá chắn 4% HP tối đa của tường** (40 HP ở Màn 1). Lá chắn hấp thụ sát thương trước HP và không cộng dồn quá 1 lớp.

**Chủ động — Địa Trấn** (hồi chiêu **14 giây**)
Làm lún đất quanh tường: mọi chuột trong **bán kính 3 ô quanh slot** Thổ Miêu bị **đẩy lùi 1 ô** (ra xa tường = sang phải, không quá mép xuất quân), chịu **100% ATK** và bị `Chậm` 30% trong **2 giây**.

**Vai trò chiến thuật:** Khắc chuột **Thủy** (ngắt `Tái Sinh`, chặn `Xác Sống` của Tinh Anh/Boss Thủy). Địa Trấn đẩy chuột rời cổng → giảm áp lực tường tức thời. Thành Lũy + Thạch Giáp là "bảo hiểm" khi tường đã thấp.

**Gợi ý:** luôn có mặt ở các màn nhiều chuột Thủy; đặt gần giữa tường khi Boss Thủy (hoặc Tinh Anh Thủy) đi vào giữa. Vì tầm chỉ **1/3 bản đồ**, Thổ Miêu chỉ bắn khi chuột đã vào 1/3 sân sát tường — bù lại `Địa Trấn` (bán kính 3 ô quanh slot) **không phụ thuộc tầm** nên Thổ vẫn hữu ích ngay cả khi chuột chưa vào tầm.

---

### 6.7. So sánh nhanh đội hình

| Tiêu chí | Kim (rối) | Mộc (dây leo) | Thủy (tia nước) | Hỏa (cung) | Thổ (đá) |
|---|---|---|---|---|---|
| Sát thương đơn mục tiêu | ★★★ | ★ | ★★ | ★★★★★ | ★★ |
| Sát thương diện rộng | ★ | ★★★ | ★★★★★ | ★★★ | ★★★★ |
| Khống chế | ★★★★★ (choáng) | ★★★★ (trói) | ★★★★ (chậm/đóng băng) | ★ | ★★★ (chậm + đẩy lùi) |
| Hỗ trợ tường | — | ★★★★★ (hồi máu) | — | — | ★★★★ (giảm dmg + lá chắn) |
| Tầm với (chiều sâu sân, v1.8) | ★★★★★ (7 ô — toàn bản đồ, tia thẳng) | ★★ (3,5 ô — từ giữa bản đồ) | ★★★★★ (7 ô — toàn bản đồ) | ★★★★★ (7 ô — toàn bản đồ) | ★ (≈2,3 ô — 1/3 bản đồ) |
| Sát thương khắc chế | ★★★ | ★★★ | ★★★★ | ★★★★★ | ★★★★ (kháng hồi sinh) |

---

### 6.8. Tiến hóa tướng — 2 bậc (v1.1)

Mỗi tướng có bộ đếm **"Buff nâng cấp đã nhận"** (chỉ tính **buff riêng của tướng đó** nhận từ rương; **mỗi thẻ buff riêng = 1 điểm**).

| Mốc | Điều kiện | Kết quả |
|---|---|---|
| **Tiến hóa bậc 1** | Nhận buff nâng cấp **thứ 4** | Đổi ngoại hình sang **Hình thái 1** + **chọn 1 trong 3 buff đặc biệt bậc 1** (mục 12.10) |
| **Tiến hóa bậc 2** | Nhận buff nâng cấp **thứ 9** | Đổi ngoại hình sang **Hình thái 2** + **chọn 1 trong 3 buff đặc biệt bậc 2** (mục 12.10) |

**Quy tắc chi tiết:**

| Quy tắc | Nội dung |
|---|---|
| Điểm tiến hóa tính gì? | Chỉ **buff riêng của tướng** đó nhận từ rương (mỗi thẻ = +1 điểm, kể cả thẻ "Biến thể" Sử Thi). **Không tính** buff chung, **không tính** buff đặc biệt tiến hóa, **không tính** buff của tướng khác |
| Trần bộ đếm | Tối đa **9 điểm**; sau bậc 2 tướng vẫn nhận tiếp buff nhưng không có bậc 3 |
| Nguồn buff riêng | 6 buff riêng/tướng, tổng cộng **14 tầng** có thể nhận (3 buff Thường ×3 + 2 buff Hiếm ×2 + 1 buff Sử Thi ×1) → đủ dư địa đạt mốc 9 |
| Thời điểm kiểm tra | Ngay khi thẻ buff được áp dụng (lúc chọn hoặc lúc hệ thống chọn ngẫu nhiên khi hết 30 giây) |
| Đặt lại | Bộ đếm và tiến hóa **reset mỗi màn** (giống toàn bộ buff trong màn) |
| Giới hạn theo màn | Màn 1 (8 rương) chỉ đủ dạy **bậc 1**; **bậc 2** xuất hiện lần đầu ở Màn 4–5 (tổng rương ≥ 11, xem 21.1) |
| Hiển thị | Thanh tiến hóa trên thẻ tướng/HUD: `3/4 → Tiến hóa 1`; sau bậc 1: `6/9 → Tiến hóa 2` |

**Luồng khi tiến hóa (xảy ra ngay sau khi chọn thẻ buff, trước rương kế tiếp trong hàng đợi):**

1. Bộ đếm chạm 4 (hoặc 9) → kích hoạt tiến hóa.
2. Đoạn phim ngắn **1.2 giây**: hào quang, **đổi ngoại hình** (sprite mới + hiệu ứng kỹ năng mới), nhạc hiệu riêng; bấm *Bỏ qua* được.
3. Mở **modal "Buff Đặc Biệt"**: đúng **3 lựa chọn** — toàn bộ pool buff đặc biệt của tướng ở bậc đó (3 thẻ).
4. Áp dụng **cùng luật với rương buff**: **bắt buộc chọn 1**, không hủy, **đồng hồ 30 giây**, hết giờ hệ thống chọn ngẫu nhiên đều 1/3.
5. Sau khi chọn: buff đặc biệt được áp dụng (unique), **chiêu chủ động của tướng được nạp sẵn** để ăn mừng tiến hóa.
6. Tiến hóa **không tốn thẻ rương** và không ảnh hưởng bộ đếm của tướng khác. Mỗi thẻ buff chỉ áp dụng cho 1 tướng nên mỗi lúc chỉ có 1 tướng tiến hóa; riêng thẻ `gen_tien_hoa` (buff chung) cộng điểm cho cả đội → xử lý tiến hóa lần lượt theo **thứ tự slot ① → ④** (v1.7).

**Thay đổi ngoại hình theo bậc (v1.4 — nhân hóa, mặc quần áo người, hở mặt và đuôi):**

| Tướng | Hình thái gốc | Hình thái tiến hóa 1 | Hình thái tiến hóa 2 |
|---|---|---|---|
| **Kim Miêu** | **Mèo Anh lông ngắn** (xám xanh, má bầu, mắt đồng) mặc **đồ thợ rèn** (áo gi-lê da, tạp dề, giáp vai đồng), rối kim loại nhỏ | **Kim Miêu – Xích Kim Chiến Miêu**: giáp đồng toàn thân kiểu chiến binh, áo choàng đỏ ngắn, mũ trụ **hở mặt & hai tai**, mắt ánh kim, rối to hơn | **Kim Miêu – Kim Cương Chiến Thần**: giáp pha lê kim cương, áo choàng dài thêu chỉ vàng, vương miện mở, rối khổng lồ, hào quang kim cương |
| **Mộc Miêu** | **Mèo mướp ta** (lông vằn xanh rêu, đuôi dài thon) mặc **áo bà ba vải thô màu rêu**, quần ống rộng, khăn rằn, đuôi buộc dây leo | **Mộc Miêu – Nữ Thần Rừng Xanh**: áo dài lá xanh, hoa nở quanh tai, chân đất mọc hoa, dây leo phát sáng | **Mộc Miêu – Cổ Thụ Thần**: áo choàng vỏ cây, tán lá lớn sau lưng, rễ quấn cổ chân, dây leo khổng lồ |
| **Thủy Miêu** | **Mèo Ba Tư trắng** (lông dài, mũi tẹt, mắt xanh ngọc, đuôi xù) mặc **áo sơ mi xanh nhạt xắn tay**, quần ngắn, khăn xanh quàng cổ, đuôi buộc dải lụa xanh | **Thủy Miêu – Tinh Linh Sóng Xanh**: váy áo vảy cá xanh ngọc, dải lụa nước bay, vây nước quanh vai, tia nước sáng hơn | **Thủy Miêu – Long Nữ Biển Cả**: giáp vảy rồng băng, sừng rồng trên đầu (**không che mặt**), vòng nước quay quanh thân |
| **Hỏa Miêu** | **Mèo Mỹ lông ngắn màu cam** (cơ bắp, mõm vuông rõ) mặc **áo da ngắn tay viền chỉ vàng**, khăn đỏ, ống quần quấn vải, bao tên sau lưng, chóp đuôi có búi lửa nhỏ | **Hỏa Miêu – Cung Thủ Lửa**: áo da + giáp ngực nhẹ, mũ trùm **hở tai & mặt**, cung lửa, mũi tên xanh lửa | **Hỏa Miêu – Phượng Hoàng Chiến Binh**: giáp lông vũ phượng, áo choàng lửa, cánh lửa sau lưng |
| **Thổ Miêu** | **Mèo Munchkin nâu đất** (bốn chân ngắn, thân dài chắc) mặc **áo ghi-lê thợ mỏ nâu đất**, quần bảo hộ, khăn quấn cổ, balo đá nhỏ, đuôi đeo vòng đá | **Thổ Miêu – Thiết Giáp Sơn Thần**: giáp đá, lá chắn đá, áo choàng đất, mũ giáp **hở mặt** | **Thổ Miêu – Thái Sơn Thần**: áo giáp sơn thạch, nắm đấm đá khổng lồ, thân núi non sau lưng, mây núi quấn vai |

> **Quy tắc mỹ thuật khi tiến hóa (v1.4):** tiến hóa chỉ **thay/thêm trang phục – giáp – phụ kiện – hào quang – vũ khí**; **không** chuyển sang dáng thú bốn chân, **không** che mặt hay giấu đuôi (quy tắc H3–H5, mục 22.3). Bảng mô tả chi tiết trang phục: mục 22.4.

> **Giới tính qua tiến hóa (v1.5):** giới tính **giữ nguyên ở cả 3 hình thái** — **Mộc Miêu** (nữ): *Nữ Thần Rừng Xanh → Cổ Thụ Thần*; **Thủy Miêu** (nữ): *Tinh Linh Sóng Xanh → Long Nữ Biển Cả*; **Kim Miêu** (nam): *Xích Kim Chiến Miêu → Kim Cương Chiến Thần*; **Hỏa Miêu** (nam): *Cung Thủ Lửa → Phượng Hoàng Chiến Binh*; **Thổ Miêu** (nam): *Thiết Giáp Sơn Thần → Thái Sơn Thần*. Tên gọi hình thái đã khớp giới tính — không đổi tên.

> **Ngoài màn (meta):** lần đầu đạt một hình thái tiến hóa ở bất kỳ màn nào sẽ mở khóa mục tương ứng trong **Hồ sơ Mèo** (sưu tầm, không cộng chỉ số). Tiến hóa trong màn vẫn phụ thuộc vào buff của màn đó.

---

## 7. Kẻ địch — Đàn chuột zombie

### 7.1. Triết lý thiết kế kẻ địch

- Tất cả kẻ địch đều là **chuột zombie**: chậm, đông, mục tiêu duy nhất là **tường thành**. Chúng **không tấn công mèo**, chỉ có một số kỹ năng gây bất lợi cho mèo (choáng, làm chậm).
- Mỗi con chuột mang đúng **1 hệ Ngũ Hành** → người chơi đọc hệ để chọn tướng khắc chế.
- Đặc tính phòng thủ của chuột **chỉ bị vô hiệu bởi sát thương khắc chế** (mục 5.3) — đây là cách hiện thực yêu cầu *"chúng sẽ bị khắc chế bởi sát thương nguyên tố"*.
- Ba chỉ số cơ bản: **HP** (máu), **WDM** (sát thương lên tường mỗi đòn), **Tốc độ** (ô/giây).

### 7.2. Bảng kẻ địch thường (Màn 1)

| Kẻ địch | Hệ | HP | WDM | Nhịp đánh | Tốc độ (ô/s) | Đặc tính (chỉ bị vô hiệu bởi hệ khắc chế) |
|---|---|---|---|---|---|---|
| **Chuột Xác Mộc** | Mộc | 90 | 8 | 1.2s | 1.1 | *Nhanh nhẹn*: không có đặc tính phòng thủ — dễ hạ, nhưng đông và nhanh |
| **Chuột Xác Thổ** | Thổ | 150 | 12 | 1.4s | 0.8 | **Da Đá**: giảm 20% sát thương từ hệ không khắc chế |
| **Chuột Xác Thủy** | Thủy | 120 | 10 | 1.3s | 0.9 | **Tái Sinh**: hồi 8 HP/giây nếu 3 giây gần nhất không nhận đòn khắc chế |
| **Chuột Xác Hỏa** | Hỏa | 110 | 14 | 1.0s | 1.2 | **Thiêu Đốt**: đòn lên tường gây thêm 3 sát thương/giây trong 3 giây (bỏ qua giảm sát thương) |
| **Chuột Xác Kim** | Kim | 170 | 16 | 1.6s | 0.7 | **Giáp Kim**: giảm 25% sát thương từ hệ không khắc chế |
| **Thử Tặc** | Mộc | 60 | 6 | 1.0s | **1.8** | Chạy nhanh nhất; HP thấp; đi chéo nhanh qua khe tầm bắn để thử phản xạ người chơi |
| **Chuột Đục Tường** | Thổ | 110 | **60** (nổ) | — (nổ 1 lần) | 0.8 | **Tự Nổ**: khi chạm tường (x ≤ 0,5) lập tức gây 60 sát thương (bỏ qua giảm sát thương) rồi chết |

**Hệ số khắc chế chuột (hệ nào đánh vào là ×1.75):**

| Chuột | Bị khắc chế bởi |
|---|---|
| Chuột Xác Mộc · Thử Tặc | **Kim** |
| Chuột Xác Thổ · Chuột Đục Tường | **Mộc** |
| Chuột Xác Thủy | **Thổ** |
| Chuột Xác Hỏa | **Thủy** |
| Chuột Xác Kim | **Hỏa** |

### 7.3. Quy tắc đặc tính (pseudocode)

```
// Da Đá / Giáp Kim / Kim Giáp (Boss)
if (isArmored(target)) {
    if (elementMultiplier == 1.75) damage = baseDamage;             // khắc chế: bỏ qua giáp
    else damage = baseDamage * (1 - armorReduction);                // 0.80 / 0.75 / 0.70
}

// Tái Sinh (chuột Thủy)
if (target.element == WATER && timeSinceLastCounterHit(target) > 3s) {
    target.hp = min(target.maxHp, target.hp + 8 * dt);
}

// Thiêu Đốt (chuột Hỏa) — cộng dồn tối đa 3 lần
onWallHit(ratFire):
    addBurnStackToWall(dps = 3, duration = 3, ignoreReduction = true)

// Tự Nổ (Chuột Đục Tường)
onReachGate(sapper):
    damageWall(60, ignoreReduction = true)
    kill(sapper)
```

### 7.4. Tinh Anh — *Thủy Tướng Thử* (xuất hiện ở **Turn 9**)

| Thuộc tính | Giá trị |
|---|---|
| Tên | **Chuột Tinh Anh — Thủy Tướng Thử** |
| Hệ | **Thủy** → bị khắc chế bởi **Thổ Miêu** (×1.75) |
| Ngoại hình (nhân hóa, v1.4) | Chuột xám **đứng thẳng, mặc giáp tướng Thủy**: giáp vảy cá xanh ngọc, áo choàng vải ướt rách mép, mũ tướng **hở hai tai & mặt**, tay cầm gậy san hô; **mặt chuột (râu, mũi) và đuôi dài luôn lộ ra** (mục 22.5) |
| HP | **1500** |
| WDM | 25 |
| Nhịp đánh | 1.6s |
| Tốc độ | 0.6 ô/s (chậm, nên bị bắt kịp dễ dàng) |
| Điểm xuất quân | **Giữa cạnh phải (y = 5) → đi thẳng sang trái tới giữa tường (y = 5)** (hiển thị rõ trên tình báo — v1.7) |
| Kích thước | 2× chuột thường (dễ nhận biết) |

**Kỹ năng:**

| Tên | Loại | Mô tả |
|---|---|---|
| **Xác Sống** | Bị động | Khi HP về 0, hồi sinh 1 lần với **30% HP** (450 HP) sau 1.5 giây — **trừ khi** đòn kết liễu là sát thương khắc chế (Thổ) |
| **Hào Quang Thủy Triều** | Hào quang | Chuột trong bán kính 3 ô quanh Tinh Anh được **+15% tốc độ di chuyển** |
| **Sóng Thủy Triều** | Chủ động (mỗi 10 giây) | Gây **15 sát thương lên tường** (bỏ qua giảm sát thương) và làm **1 tướng ngẫu nhiên bị chậm 30% tốc đánh trong 3 giây** |
| **Thân Thủy** | Bị động | Miễn nhiễm hiệu ứng `Trói` và `Đóng Băng`; chỉ chịu `Choáng` (từ rối kim loại của Kim Miêu) |

**Chiến thuật khuyến nghị:** đặt Thổ Miêu ở **slot ② hoặc ③** (gần giữa tường — nơi Tinh Anh đi vào), dùng **Địa Trấn** đẩy Tinh Anh rời cổng khi nó áp sát, kết hợp **Hồi Sinh Chi Lộ** / **Băng Hà** để giảm áp lực. Tinh Anh là lý do chính khiến Thổ Miêu được ưu tiên trong 4 tướng.

**Phần thưởng khi hạ:** 100% rớt **Rương Bạc (Rương Tinh Anh)**.

---

### 7.5. Boss — *Chuột Vương Kim Giáp* (xuất hiện ở **Turn 15**)

| Thuộc tính | Giá trị |
|---|---|
| Tên | **Chuột Vương Kim Giáp** (Boss) |
| Hệ | **Kim** → bị khắc chế bởi **Hỏa Miêu** (×1.75) |
| Ngoại hình (nhân hóa, v1.4) | Chuột khổng lồ **đứng thẳng, mặc giáp vàng hoàng gia**: giáp Kim Giáp toàn thân, áo choàng đỏ rách tả tơi, vương miện lệch **có 2 lỗ cho tai**, đuôi to đeo nhẫn vàng, tay cầm quyền trượng; **mặt chuột (râu dài, mắt hí) lộ rõ** (mục 22.5) |
| HP | **3200** |
| WDM | 40 |
| Nhịp đánh | 1.8s |
| Tốc độ | 0.5 ô/s |
| Điểm xuất quân | **Giữa cạnh phải (y = 5) → đi thẳng sang trái tới giữa tường (y = 5)** (hiển thị rõ trên tình báo — v1.7) |
| Kích thước | 4× chuột thường; thanh HP riêng ở đầu màn hình |

**Kỹ năng:**

| Tên | Loại | Mô tả |
|---|---|---|
| **Kim Giáp Bất Hoại** | Bị động | Giảm **30% sát thương** từ mọi hệ **trừ Hỏa** (hệ khắc chế) |
| **Xác Sống** | Bị động | Hồi sinh 1 lần với **30% HP** (960 HP) — **trừ khi** đòn kết liễu là sát thương Hỏa |
| **Chấn Động Thành** | Chủ động (mỗi 15 giây) | Gây **25 sát thương lên tường** (bỏ qua giảm sát thương) và **choáng 1 tướng ngẫu nhiên 2 giây** |
| **Triệu Hồi Đàn Chuột** | Kích hoạt ở mốc **66% HP** và **33% HP** | Triệu hồi **4 Chuột Xác Kim** ngay tại **giữa tường (y = 5)** |
| **Cuồng Nộ** | Kích hoạt ở mốc **25% HP** | +30% tốc độ đánh, +20% WDM trong suốt phần còn lại |
| **Uy Áp** | Bị động | Miễn nhiễm `Trói`, `Choáng`; chỉ chịu `Đóng Băng` với thời gian giảm 50% (1.25 giây) |

**Chiến thuật khuyến nghị:** Hỏa Miêu **bắt buộc** đặt ở **slot ② hoặc ③** (gần giữa tường — nơi Boss đi vào), dồn **Mưa Tên Lửa** vào các mốc triệu hồi để dọn chuột Kim. Mộc Miêu giữ tường, Thổ Miêu bật Địa Trấn (đẩy Boss rời cổng) khi Boss vào 25% HP.

**Phần thưởng khi hạ:** 100% rớt **Rương Vàng (Rương Boss)**.

---

### 7.6. Bảng nhanh hệ khắc chế kẻ địch đặc biệt

| Kẻ địch | Hệ | Hệ khắc chế | Tướng khắc chế | Hệ bị khắc (không nên dùng) |
|---|---|---|---|---|
| Thủy Tướng Thử (Tinh Anh, T9) | Thủy | Thổ | **Thổ Miêu** | Hỏa (×0.65) |
| Chuột Vương Kim Giáp (Boss, T15) | Kim | Hỏa | **Hỏa Miêu** | Thủy (×0.65) |

### 7.7. Kẻ địch mới mở khóa theo màn (v1.1)

| Màn | Kẻ địch mới | Hệ | HP | WDM | Tốc (ô/s) | Đặc tính |
|---|---|---|---|---|---|---|
| M2 — Hải Phòng | **Trâu Thử** (Chuột Chọi Trâu) | Thổ | 320 | 24 | 0.55 | `Da Đá` (−20%); nặng, nhịp đánh 1.8s |
| M3 — Huế | **Chuột Cấm Vệ** | Mộc | 130 | 7 | 0.9 | `Trống Cung Đình`: mỗi 8s làm 1 tướng ngẫu nhiên −25% tốc đánh trong 3s |
| M4 — Đà Nẵng | **Rồng Thử** | Hỏa | 140 | 13 | 1.1 | `Bay Lượn`: miễn `Trói`; hiệu ứng làm chậm chỉ còn 50% hiệu lực |
| M5 — Nha Trang | **Chuột Sứa** | Thủy | 90 | 8 | 1.0 | `Châm`: khi chết làm 1 tướng ngẫu nhiên −20% tốc đánh trong 3s; `Tái Sinh` |
| M6 — Đà Lạt | **Chuột Thông** | Mộc | 260 | 14 | 0.7 | `Vỏ Thông`: giảm 15% sát thương Hỏa, miễn `Thiêu Đốt` |
| M7 — Vũng Tàu | **Chuột Còng** | Thổ | 300 | 18 | 0.6 | `Giáp Cua`: giảm 30% sát thương trừ hệ khắc chế (Mộc) |
| M8 — TP. Hồ Chí Minh | **Chuột Xe Ôm** | Kim | 80 | 7 | **1.8** | `Lạng Lách`: miễn `Trói`; làm chậm chỉ còn 50% hiệu lực |
| M9 — Cần Thơ | **Chuột Ghe** | Thủy | 200 | 10 | 0.9 | `Chở Quân`: khi chết nhả ra 2 Thử Tặc; `Tái Sinh` |
| M10 — Hà Nội (cuối) | **Chuột Vệ Sĩ Hoàng Thành** | Kim | 220 | 15 | 0.8 | `Giáp Kim` (−25%); chỉ xuất hiện trong đợt triệu hồi của Boss |

> Tinh Anh và Boss của từng màn được thiết kế riêng theo văn hóa địa phương — xem **mục 21** (mục 7.4 và 7.5 là Tinh Anh/Boss của **Màn 1**).

### 7.8. Tạo hình nhân hóa quân chuột (v1.4)

Toàn bộ quân chuột là **chuột zombie nhân hóa**: đứng/khom kiểu người bằng hai chân sau, **mặc quần áo người rách rưới, vá víu**, cầm đạo cụ bằng hai bàn tay; **đầu chuột (mặt, mũi nhọn, râu, hai tai) và đuôi dài luôn lộ ra ngoài** — không mũ trùm kín mặt, không bộ liền thân giấu đuôi (quy tắc H1–H7, mục 22.3). Mỗi loại mang **màu + dấu hiệu hệ** trên trang phục để người chơi đọc hệ từ xa.

| Kẻ địch | Dáng nhân hóa & trang phục | Dấu hiệu hệ trên trang phục |
|---|---|---|
| **Chuột Xác Mộc** | Khom, gầy; áo vải rêu rách vai, quần đùi xé gấu, dây leo quấn cổ tay | Vai nhuộm xanh rêu, lá khô cài trên vai |
| **Chuột Xác Thổ** | Đứng nặng nề, bè ngang; áo chẽn nâu đất dày, đeo đá vụn ở thắt lưng | Miếng đá bản to trên vai (như "Da Đá") |
| **Chuột Xác Thủy** | Áo vải ướt xanh sẫm rách, quần vá, tai rũ | Vai ướt sáng bóng, bong bóng nước nhỏ quanh chân |
| **Chuột Xác Hỏa** | Áo cam cháy sém viền đen, khăn đỏ quấn cổ, tay áo cháy dở | Mép áo còn than hồng |
| **Chuột Xác Kim** | Áo gi-lê giáp thiếc, đệm vai đồng, mũ bảo hộ **hở mặt & tai** | Đinh tán đồng, ánh kim ở vai (như "Giáp Kim") |
| **Thử Tặc** | Nhỏ, gầy, chạy khom; áo chẽn rách, mũ trộm **có 2 lỗ tai**, túi vải sau lưng | Mảnh vải xanh rêu buộc cổ tay |
| **Chuột Đục Tường** | Áo phản quang rách, tạp dề thợ mỏ, đeo bao thuốc nổ/búa sau lưng | Quả nổ có dải đỏ – vàng |

**Kẻ địch mở khóa theo màn (mục 7.7) — tạo hình cùng nguyên tắc:**

| Kẻ địch | Trang phục nhân hóa |
|---|---|
| Trâu Thử (M2) | Chuột lực điền vai u, **yếm trâu** + giáp thừng, dây thừng quấn cổ tay |
| Chuột Cấm Vệ (M3) | Lính cung đình: áo đỏ – vàng son rách, mũ quan **hở mặt**, tay cầm trống cung đình |
| Rồng Thử (M4) | Áo vảy rồng đỏ – vàng, mấu cánh vải sau lưng, đuôi có vảy |
| Chuột Sứa (M5) | Áo choàng mỏng xanh ngọc như dù sứa, tua vải rủ, đuôi dài trong suốt |
| Chuột Thông (M6) | Áo choàng vỏ thông nâu, mũ len **hở tai**, gai thông trên vai |
| Chuột Còng (M7) | Giáp mai cua, áo bện rơm, càng cua đeo như găng tay |
| Chuột Xe Ôm (M8) | Áo khoác bomber rách, mũ bảo hiểm **hở mặt**, dải khăn bay sau lưng |
| Chuột Ghe (M9) | Áo bà ba rách, khăn rằn buộc đầu, áo tơi lá sau lưng |
| Chuột Vệ Sĩ Hoàng Thành (M10) | Giáp cấm quân xanh – đỏ vá víu, mũ giáp **hở mặt**, khiên gỗ nhỏ |

**Tinh Anh & Boss (mục 7.4, 7.5):** mặc trang phục **tướng lĩnh / hoàng gia** đúng hệ (Thủy Tướng Thử: giáp vảy cá + mũ tướng hở tai; Chuột Vương Kim Giáp: giáp vàng + áo choàng đỏ rách + vương miện lệch có lỗ tai). Kích thước 2× / 4× chuột thường; **mặt và đuôi vẫn lộ** để giữ nhất quán thế giới nhân hóa.

> Trang phục chuột **địa phương hóa theo từng màn** (áo the phố cổ, áo thủy thủ, áo dài ngũ thân, áo bà ba, áo khoác bomber…) xem cột mới ở **mục 21.13**.

---

## 8. Cấu trúc 20 turn (Tinh Anh turn 9, Boss turn 15)

### 8.1. Bảng tổng hợp 20 turn (Màn 1 — khung chuẩn, v1.2)

> **Cách đọc:** mỗi turn **chỉ 1 đợt** (giãn cách 0,25–0,35 giây/con), trừ turn 9 và 15 có thêm đợt triệu hồi riêng của địch. **Vùng xuất quân** (Bắc / Giữa / Nam) chỉ là nơi chuột xuất hiện — **không phải làn**: chuột đi thẳng, có thể chéo, tới một điểm bất kỳ trên tường. `Tổng HP` gồm HP chuột thường, Tinh Anh/Boss và chuột triệu hồi.

> **v1.2 · cập nhật v1.7:** Đã bỏ cách chia làn; thời lượng turn rút gọn để cả màn còn **5–6 phút** (mục 3.4). **Tinh Anh/Boss xuất hiện ở giữa cạnh PHẢI (y = 5) và đi thẳng (sang trái) tới giữa tường (y = 5)**; chuột thường vào sân từ **mép phải**. Các màn 2–10 dùng chung khung này, chỉ thay thành phần theo khúc (mục 21).

| Turn | Thành phần | Vùng xuất quân (Bắc / Giữa / Nam) | Tổng HP | Ghi chú |
|---|---|---|---|---|
| 1 | Mộc ×6 | Giữa ×3, Nam ×3 | 540 | Hướng dẫn: vùng Bắc trống — nhắc người chơi đọc vùng xuất quân trên tình báo |
| 2 | Mộc ×8 | Bắc ×4, Nam ×4 | 720 | Lần đầu 2 vùng cùng lúc |
| 3 | Mộc ×6, Thổ ×2 | Bắc ×3, Giữa: Thổ ×2, Nam ×3 | 840 | Xuất hiện `Da Đá` lần đầu (chuột Thổ) |
| 4 | Thổ ×8 | Giữa ×4, Bắc ×2, Nam ×2 | 1200 | Khúc Thổ bắt đầu — cần Mộc Miêu |
| 5 | Thổ ×6, Mộc ×3 | Giữa: Thổ ×3 · Bắc: Thổ ×3 · Nam: Mộc ×3 | 1170 | Ba vùng đều có quân |
| 6 | Thổ ×10 | Giữa ×4, Bắc ×3, Nam ×3 | 1500 | Đỉnh khúc Thổ |
| 7 | Thổ ×6, Mộc ×4, Thử Tặc ×2 | Giữa: Thổ ×3 · Bắc: Thử Tặc ×2 + Mộc ×2 · Nam: Thổ ×3 + Mộc ×2 | 1380 | **Thử Tặc lần đầu** (tốc độ 1,8 ô/s) |
| 8 | Mộc ×6, Thổ ×6, Đục Tường ×1 | Bắc: Mộc ×3 + Đục Tường ×1 · Giữa: Thổ ×3 · Nam: Mộc ×3 + Thổ ×3 | 1550 | **Đục Tường lần đầu** — kết thúc khúc Thổ; rương rớt trong turn vẫn có thể ra **Thẻ Triệu Hồi** (mục 10.3) |
| 9 | **Tinh Anh Thủy ×1**, Thủy ×6, Mộc ×4, Thử Tặc ×2 | Giữa: **Tinh Anh** + Thủy ×2 · Bắc: Thủy ×2 + Mộc ×2 · Nam: Thủy ×2 + Mộc ×2 + Thử Tặc ×2 | 2700 | ⚠️ **TINH ANH — Thủy Tướng Thử** (giữa sân → giữa tường) — xem mục 7.4 |
| 10 | Hỏa ×8 | Bắc ×4, Nam ×4 | 880 | Mở khúc Hỏa — chuột nhanh, thiêu đốt tường |
| 11 | Hỏa ×10 | Giữa ×4, Bắc ×3, Nam ×3 | 1100 | |
| 12 | Hỏa ×8, Thủy ×2 | Bắc: Hỏa ×4 · Nam: Hỏa ×4 · Giữa: Thủy ×2 | 1120 | Bắt đầu trộn chuột Thủy (`Tái Sinh`) |
| 13 | Hỏa ×6, Thủy ×6 | Bắc: Hỏa ×3 + Thủy ×3 · Nam: Hỏa ×3 + Thủy ×3 | 1380 | Hai hệ trộn trong cùng vùng |
| 14 | Hỏa ×4, Thủy ×4, Thổ ×4, Đục Tường ×1 | Giữa: Thổ ×4 + Đục Tường ×1 · Bắc: Hỏa ×2 + Thủy ×2 · Nam: Hỏa ×2 + Thủy ×2 | 1630 | Chuẩn bị cho Boss — 3 hệ xuất hiện |
| 15 | **BOSS Kim ×1**, Kim ×6, Hỏa ×4 (+ 8 Kim triệu hồi) | Bắc ×2 Kim, Giữa ×2 Kim, Nam ×2 Kim · (sau 2 giây) **BOSS + Hỏa ×4 tại Giữa** | 6020 | ⚠️ **BOSS — Chuột Vương Kim Giáp** (giữa sân → giữa tường) — xem mục 7.5 |
| 16 | Thủy ×8 | Bắc ×4, Nam ×4 | 960 | Mở khúc Thủy — chuột có `Tái Sinh` |
| 17 | Thủy ×10, Thử Tặc ×2 | Bắc: Thủy ×3 + Thử Tặc ×1 · Giữa: Thủy ×4 · Nam: Thủy ×3 + Thử Tặc ×1 | 1320 | Thử Tặc đi chéo nhanh để thử khe tầm bắn |
| 18 | Thủy ×8, Hỏa ×4 | Bắc: Thủy ×4 + Hỏa ×2 · Nam: Thủy ×4 + Hỏa ×2 | 1400 | Hai hệ bổ trợ (Hỏa sinh Thổ, Thủy sinh Mộc) |
| 19 | Kim ×6, Thủy ×6, Mộc ×4 | Giữa: Kim ×2 + Thủy ×2 + Mộc ×2 · Bắc: Kim ×2 + Thủy ×2 + Mộc ×1 · Nam: Kim ×2 + Thủy ×2 + Mộc ×1 | 2100 | 3 hệ cùng lúc — kiểm tra buff toàn đội |
| 20 | Mộc ×8, Hỏa ×6, Thổ ×4, Đục Tường ×2, Thử Tặc ×2 | Bắc: Mộc ×4 + Hỏa ×3 + Thổ ×2 + Đục Tường ×1 + Thử Tặc ×1 · Nam: Mộc ×4 + Hỏa ×3 + Thổ ×2 + Đục Tường ×1 + Thử Tặc ×1 | 2320 | **TRẬN CUỐI** — đủ 5 hệ, hai cánh cùng lúc |

### 8.2. Phân bố nguyên tố toàn màn

| Hệ | Số chuột thường (gồm triệu hồi) | Tỉ lệ | Tướng khắc chế |
|---|---|---|---|
| Mộc (gồm Thử Tặc) | 57 | 25.1% | Kim Miêu |
| Thổ (gồm Đục Tường) | 50 | 22.0% | Mộc Miêu |
| Thủy | 50 | 22.0% | Thổ Miêu |
| Hỏa | 50 | 22.0% | Thủy Miêu |
| Kim | 20 | 8.8% | Hỏa Miêu |
| **Tổng chuột thường** | **227** | **100%** | — |
| Tinh Anh (Thủy) | 1 | — | Thổ Miêu |
| Boss (Kim) | 1 | — | Hỏa Miêu |

**Tổng HP toàn màn: 31.830 HP** (chuột thường + Tinh Anh + Boss + triệu hồi).

### 8.3. Nguyên tắc xuất hiện & di chuyển (spawn & movement rules, v1.2)

| Quy tắc | Giá trị |
|---|---|
| Số đợt / turn | **1 đợt** (turn 9 và 15 có thêm đợt địch riêng) |
| Khoảng cách xuất hiện giữa 2 chuột | **0,25–0,35 giây** (cả turn xuất hiện xong trong ~2–4 giây) |
| Vùng xuất quân | 3 vùng ở **mép phải** (v1.7): **Bắc** (y 7–10) · **Giữa** (y 3,5–6,5) · **Nam** (y 0–3); mỗi chuột xuất hiện tại 1 điểm ngẫu nhiên trong vùng — ghi rõ ở bảng 8.1 |
| Đường đi | Chọn ngẫu nhiên 1 **điểm trên tường (y ∈ [1, 9])** khi xuất hiện → đi **thẳng sang trái** tới đó (chéo tuỳ ý). **Không có làn cố định** |
| Tinh Anh | Xuất hiện **đầu turn 9** tại **giữa cạnh phải (y = 5)**, đi thẳng (sang trái) tới **giữa tường** |
| Boss | Xuất hiện ở **đợt 2 của turn 15 (sau 2 giây)** tại **giữa cạnh phải (y = 5)**, cùng 4 Hỏa hộ vệ, đi thẳng tới giữa tường |
| Triệu hồi của Boss | Kích hoạt theo mốc HP (66% / 33%): chuột triệu hồi xuất hiện tại **giữa cạnh phải**, đi thẳng tới giữa tường |
| Khi chạm tường (x ≤ 0,5) | Dừng lại và tấn công tường theo nhịp đánh; nhiều chuột có thể đánh tường tại các điểm khác nhau |
| Vì sao vẫn cần tình báo vùng? | Vùng xuất quân quyết định **hướng chuột đi** → chọn slot (①/④ cho vùng Bắc/Nam, ②/③ cho vùng Giữa) và đặt tướng tầm ngắn cho đúng hướng |

### 8.4. Tóm tắt nhịp độ theo khúc

| Khúc | Turn | Chuột thường | Tổng HP | Vai trò thiết kế |
|---|---|---|---|---|
| Khúc 1 — Mộc | 1–3 | 22 | 2.100 | Hướng dẫn: đọc tình báo, vùng xuất quân, hệ |
| Khúc 2 — Thổ | 4–8 | 52 | 6.800 | Dạy về giáp `Da Đá`; rương Gỗ có thể chứa **Thẻ Triệu Hồi** tướng thứ 4 |
| Điểm nghẽn 1 | 9 | 12 + Tinh Anh | 2.700 | Kiểm tra Thổ Miêu (hoặc build đủ mạnh) |
| Khúc 3 — Hỏa | 10–14 | 53 | 6.110 | Chuột nhanh, thiêu đốt tường — kiểm tra Thủy Miêu |
| Điểm nghẽn 2 | 15 | 18 + Boss (gồm 8 Kim triệu hồi) | 6.020 | Kiểm tra Hỏa Miêu + quản lý tường |
| Khúc 4 — Thủy | 16–18 | 32 | 3.680 | `Tái Sinh` — kiểm tra Thổ Miêu |
| Khúc 5 — Hỗn hợp | 19–20 | 38 | 4.420 | Tổng kiểm tra toàn bộ buff + xoay ụ theo 2 cánh |
| **Tổng** | **20** | **227** | **31.830** | — |

---

## 9. Bảng tình báo & Chọn 3 tướng khởi đầu

### 9.1. Thứ tự màn hình trước trận

```
[INTRO MÀN] → [BẢNG TÌNH BÁO] ⇄ [CHỌN TƯỚNG KHỞI ĐẦU] → [XÁC NHẬN] → TURN 1
                 ▲                       │
                 └──── "Xem lại tình báo" ┘
```

- Người chơi **bắt buộc** đi qua Bảng Tình Báo một lần trước khi chọn tướng; có thể quay lại xem bất kỳ lúc nào trong lúc chọn.
- Bảng Tình Báo **mở 100%** thông tin ở Màn 1 (độ khó Thường). Ở độ khó cao hơn, một phần thông tin có thể bị ẩn (xem mục 13.6).

### 9.2. Bốn thẻ của Bảng Tình Báo

| Thẻ | Nội dung hiển thị |
|---|---|
| **① Tổng quan chiến dịch** | Dải 20 ô (turn 1→20). Mỗi ô ghi: số turn, biểu tượng hệ trội, số lượng chuột, dấu ⚠️ ở turn 9 (Tinh Anh) và turn 15 (Boss). Chạm vào 1 ô → hiện thành phần chi tiết của turn đó (bảng 8.1) |
| **② Phân bố nguyên tố** | Biểu đồ cột tỉ lệ 5 hệ (bảng 8.2) + ghi chú "Tinh Anh: Thủy · Boss: Kim" |
| **③ Hồ sơ kẻ địch** | Danh sách 7 loại chuột thường + Tinh Anh + Boss của màn (+ kẻ địch mới theo màn — mục 7.7): HP, WDM, tốc độ, đặc tính và **hệ khắc chế** (bảng 7.2, 7.4, 7.5, 21.x) |
| **④ Phân tích khắc chế** | Bảng tự sinh: mỗi tướng → hệ bị tướng đó khắc chế → các turn xuất hiện hệ đó → **Điểm khắc chế** (mục 5.4) → cảnh báo "Nếu thiếu tướng này: …" |

**v1.1 — Luật sân của màn:** hiển thị nổi bật ở đầu thẻ ① dưới dạng "khung luật đỏ" (ví dụ: *"Triều Cường — turn 5, 10, 15, 20: chuột Thủy +25% tốc độ"*), kèm tên thành phố, biểu tượng văn hóa và độ khó ước tính 1–5 ★. Người chơi cần đọc luật sân **trước khi** chọn 3 tướng khởi đầu.

**Ví dụ dòng cảnh báo ở thẻ ④:**

- Thiếu **Thổ Miêu** → "Tinh Anh turn 9 (Thủy) không bị khắc chế: HP 1500 + hồi sinh 30% + `Tái Sinh`; dự kiến tốn thêm 40–60 giây và ~300 HP tường."
- Thiếu **Hỏa Miêu** → "Boss turn 15 (Kim) chỉ nhận 70% sát thương và hồi sinh 30% (960 HP)."
- Thiếu **Thủy Miêu** → "Chuột Hỏa (50 con) không bị khắc chế: WDM 14 + thiêu đốt 3/giây; ước tính +250 HP tường tổn thất."
- Thiếu **Mộc Miêu** → "Chuột Thổ (50 con) giữ `Da Đá` (−20% sát thương) và mất nguồn hồi tường 80 HP/lần."
- Thiếu **Kim Miêu** → "Chuột Mộc (57 con) không bị khắc chế; turn 1–3 và 19–20 sẽ chậm hơn ~20%."

### 9.3. Luật chọn tướng khởi đầu

| Luật | Giá trị |
|---|---|
| Số tướng tối đa | **3** |
| Số tướng tối thiểu | **1** — chọn 1, 2 hoặc 3 tướng đều hợp lệ; chọn dưới 3 chỉ hiện gợi ý nhẹ (không chặn) |
| Tướng trùng | Không cho phép — mỗi tướng chỉ có 1 bản |
| Chọn 1–2 tướng | Hợp lệ: các tướng còn lại có thể được **triệu hồi bằng Thẻ Triệu Hồi Tướng** trong Rương Gỗ (mục 10.3); tổng tướng cả màn vẫn **≤ 4** |
| Thông tin trên thẻ tướng | Tên, hệ, vai trò, ATK – nhịp – tầm, hệ khắc chế, hệ bị khắc, **Điểm khắc chế**, danh sách turn "nên có mặt" |
| Hủy chọn | Bấm lại thẻ đã chọn để bỏ chọn |
| Sau khi xác nhận | Khóa đội hình, chuyển sang Phase Chuẩn Bị turn 1 |
| Ghi chú | v1.3: bỏ giới hạn "chỉ thêm 1 tướng ở cuối turn 8". Người chơi chọn 1–2 tướng có thể triệu hồi dần lên tối đa 4 tướng qua Thẻ Triệu Hồi (mục 10.2–10.3) |

### 9.4. Gợi ý hiển thị (không ép buộc)

- Mỗi thẻ tướng có nhãn nhỏ "✓ Khắc chế Tinh Anh", "✓ Khắc chế Boss", "Khắc chế 22–25% chuột trong màn" khi phù hợp.
- Nút **"Đội hình gợi ý"** (chỉ mở ở độ khó Thường) sẽ tô sáng 3 thẻ: **Mộc Miêu, Thủy Miêu, Hỏa Miêu** — đội hình cân bằng công/thủ (phân tích ở mục 10.6). Nút này gợi ý chọn đủ 3 tướng cho người mới; người chơi kinh nghiệm có thể chọn 1–2 tướng để dựa vào Thẻ Triệu Hồi.

### 9.5. Tình báo trong trận (Phase Chuẩn Bị)

Trong mỗi Phase Chuẩn Bị, khung tình báo thu gọn hiển thị **turn kế tiếp**:

```
┌──────────────── TÌNH BÁO TURN 13 ────────────────┐
│  Chuột:  Hỏa ×6   Thủy ×6                        │
│  Vùng xuất quân:  Bắc ×4 · Giữa ×4 · Nam ×4      │
│  (đi thẳng tới điểm ngẫu nhiên trên tường)        │
│  ⚠️ Hệ khắc chế cần:  Thủy (khắc Hỏa)            │
│                        Thổ   (khắc Thủy)          │
│  [Xem toàn bộ 20 turn]                            │
└──────────────────────────────────────────────────┘
```

- Khung này hiện trong **Phase Chuẩn Bị rút gọn (≤ 3 giây)** → người chơi có thể xoay tướng sang **slot khác** nếu cần; không xoay thì turn tự bắt đầu.
- Ở turn 9 và 15, khung hiển thị thêm thẻ **Tinh Anh / Boss** (HP, hệ, kỹ năng chính, **điểm xuất quân: giữa cạnh phải → giữa tường**).

---

## 10. Triệu hồi tướng từ Rương Gỗ & giới hạn 4 tướng/màn (v1.3)

### 10.1. Vì sao giới hạn 4 tướng?

- Màn chơi có 5 hệ nhưng người chơi chỉ được dùng **tối đa 4 tướng** → luôn thiếu ít nhất 1 hệ.
- Việc **thiếu hệ nào** là quyết định chiến lược lớn nhất của màn chơi; Bảng Tình Báo (mục 9) cung cấp đủ dữ kiện để ra quyết định đó.
- Giới hạn giúp mỗi màn chơi có "tính cách" riêng và tránh việc 5 tướng cùng đánh làm loãng bài toán khắc chế.
- **v1.3:** Giới hạn 4 tướng vẫn giữ, nhưng **cách lấp đầy 4 ô tướng thay đổi**: người chơi chọn **1, 2 hoặc 3 tướng khởi đầu**, các tướng còn lại được **triệu hồi bằng Thẻ Triệu Hồi Tướng** trong **Rương Gỗ**. **Rương Chiêu Mộ (cũ) đã bị hủy bỏ hoàn toàn.**

### 10.2. Chọn 1, 2 hay 3 tướng khởi đầu? (v1.3)

| Số tướng khởi đầu | Đội hình turn 1 | Cơ hội triệu hồi qua Rương Gỗ | Ưu điểm | Nhược điểm | Phù hợp |
|---|---|---|---|---|---|
| **3 tướng** | Mạnh nhất ngay từ đầu | Đội = 3 → **50%/rương Gỗ** có Thẻ Triệu Hồi (để lên tướng 4) | Đầu trận khỏe, phủ nhiều hệ, dễ giữ tường | Chỉ còn 1 ô triệu hồi; ít linh hoạt | Người mới, lần đầu chơi; các đội hình A/B/C ở 10.6 |
| **2 tướng** | Thiếu 1 mảng | Đội < 3 → **Rương Gỗ đầu tiên chắc chắn** có Thẻ Triệu Hồi (lên 3); sau đó 50% để lên 4 | Linh hoạt: tướng 3–4 được chọn theo diễn biến; dễ dồn buff cho 1 tướng | 2–3 turn đầu yếu hơn (ít tầm phủ) | Người đã quen màn, muốn thích nghi theo rương |
| **1 tướng** | Rất mỏng | **2 Rương Gỗ đầu tiên chắc chắn** có Thẻ Triệu Hồi (lên 2 → 3); sau đó 50% để lên 4 | Tối đa linh hoạt: 3 tướng còn lại tự chọn khi đã biết rương/buff | Dễ mất HP tường ở turn 1–4; mỗi lần triệu hồi **tốn 1 lượt chọn rương** | Người chơi chuyên sâu, thử thách |

**Nguyên tắc cân bằng:** mỗi lần triệu hồi **tốn 1 lượt chọn rương** (không được buff) → chọn ít tướng đầu = **đánh đổi buff lấy linh hoạt**; chọn 3 tướng = ổn định nhưng chỉ còn 1 ô triệu hồi. Không có lựa chọn nào "vô điều kiện tốt nhất".

### 10.3. Thẻ Triệu Hồi Tướng trong Rương Gỗ (v1.3 — thay thế Rương Chiêu Mộ)

| Hạng mục | Quy định |
|---|---|
| Nguồn xuất hiện | **Chỉ trong Rương Gỗ** (rương thường). Rương Bạc (Tinh Anh) và Rương Vàng (Boss) **không** chứa Thẻ Triệu Hồi |
| Điều kiện | Đội còn chỗ (**< 4 tướng**) **và** còn ít nhất 1 tướng chưa có mặt |
| Tỉ lệ xuất hiện | **Đội < 3 tướng → 100%** mỗi Rương Gỗ có 1 Thẻ Triệu Hồi · **Đội = 3 → 50%** mỗi Rương Gỗ · **Đội = 4 → 0%** (hết suất) |
| Vị trí trong rương | 1 trong 3 thẻ của rương — luôn là **thẻ số 2**; 2 thẻ còn lại là thẻ buff thường |
| Giới hạn | Tối đa **1 Thẻ Triệu Hồi / rương**; tổng tướng cả màn **≤ 4** (không bao giờ vượt) |
| Khi chọn Thẻ | Mở **modal chọn tướng**: hiện **tất cả tướng chưa có mặt** (1–3 thẻ tướng, đủ thông tin như mục 9.3) → chọn 1; **30 giây**, hết giờ hệ thống chọn ngẫu nhiên đều; **không hủy** |
| Sau khi chọn | Tướng mới vào đội ngay; mặc định đặt vào **slot trống đầu tiên theo thứ tự ② → ③ → ① → ④** (gần giữa tường trước) ở Phase Chuẩn Bị turn kế; người chơi có thể kéo sang slot khác (v1.7) |
| Tiến hóa | Thẻ Triệu Hồi **không** phải buff riêng → **không** cộng điểm tiến hóa; tướng mới bắt đầu với **0 điểm** |
| Rương Chiêu Mộ (cũ) | **Đã hủy bỏ** — không còn modal cố định ở turn 8 |
| Nếu bỏ qua Thẻ | Người chơi chọn 1 trong 2 thẻ buff → không triệu hồi; các Rương Gỗ sau đó vẫn có thể ra lại Thẻ Triệu Hồi theo tỉ lệ trên |
| Nhận diện UI | Thẻ Triệu Hồi có khung viền vàng, biểu tượng 🐾, nhãn "Triệu hồi tướng mới" |

> **Vì sao thay đổi (v1.3)?** Rương Chiêu Mộ cũ ép mọi người chơi nhận 1 tướng cố định ở turn 8 → giảm giá trị của việc chọn tướng từ đầu và không tạo ra quyết định. Thẻ Triệu Hồi biến "lấy thêm tướng hay lấy buff" thành **một quyết định thật** trong Rương Gỗ, đồng thời cho phép chọn 1–2 tướng khởi đầu.

### 10.4. Wireframe — Thẻ Triệu Hồi & modal chọn tướng

```
╔══════════════════════════════════════════════════════════════════════════╗
║                RƯƠNG KỸ NĂNG — GỖ             ⏱ 30s  (●──────────)      ║
║   ┌────────────────────┐  ┌────────────────────┐  ┌────────────────────┐ ║
║   │ [THƯỜNG] (1/3) ⚡   │  │ ╔══════════════════╗│  │ [SỬ THI]           │ ║
║   │   TÊN LỬA …        │  │ ║ 🐾 THẺ TRIỆU HỒI ║│  │   PHƯỢNG HOÀNG …   │ ║
║   │  🔥 Hỏa Miêu       │  │ ║ Triệu hồi 1 tướng ║│  │  🔥 Hỏa Miêu       │ ║
║   │                    │  │ ║ chưa có mặt       ║│  │                    │ ║
║   │                    │  │ ║ (bạn chọn)        ║│  │                    │ ║
║   │      [ CHỌN ]      │  │ ║     [ CHỌN ]      ║│  │      [ CHỌN ]      │ ║
║   └────────────────────┘  └────────────────────┘  └────────────────────┘ ║
╚══════════════════════════════════════════════════════════════════════════╝
        │ (chọn Thẻ Triệu Hồi)
        ▼
╔══════════════════════════════════════════════════════════════╗
║              CHỌN TƯỚNG ĐỂ TRIỆU HỒI ● 24s                   ║
║   ┌──────────────────────┐   ┌──────────────────────┐        ║
║   │  [HỆ THỔ]  Thổ Miêu  │   │  [HỆ KIM]  Kim Miêu  │        ║
║   │  Khắc chế: Thủy      │   │  Khắc chế: Mộc       │        ║
║   │  ✓ Khắc chế Tinh Anh │   │  Bị khắc bởi: Hỏa    │        ║
║   │  Điểm khắc chế: 65   │   │  Điểm khắc chế: 57   │        ║
║   │       [ CHỌN ]       │   │       [ CHỌN ]       │        ║
║   └──────────────────────┘   └──────────────────────┘        ║
║        Hết giờ: hệ thống sẽ chọn ngẫu nhiên                  ║
╚══════════════════════════════════════════════════════════════╝
```

### 10.5. Bảng phân tích "bỏ hệ nào?" (Màn 1)

> Mỗi màn có kết luận "hệ nên bỏ" riêng — xem cột **Hệ nên bỏ** ở bảng 21.3a. Bảng dưới chỉ áp dụng cho **Màn 1 — Hà Nội**.

| Bỏ hệ | 4 tướng còn lại | Hệ không được khắc chế | Rủi ro chính | Đánh giá |
|---|---|---|---|---|
| **Bỏ Kim** | Mộc, Thủy, Hỏa, Thổ | Chuột Mộc (57 con) | Turn 1–3 và 19–20 chậm hơn ~20%; không có Tinh Anh/Boss nào hệ Mộc | ⭐ **Khuyến nghị** |
| Bỏ Thủy | Kim, Mộc, Hỏa, Thổ | Chuột Hỏa (50 con) | WDM 14 + thiêu đốt, tốc độ 1.2 → tổn thất tường lớn ở turn 10–14 | ☠️ Không khuyến nghị |
| Bỏ Mộc | Kim, Thủy, Hỏa, Thổ | Chuột Thổ (50 con) | `Da Đá` (−20%) giữ nguyên ở turn 4–8; mất nguồn hồi tường 80 HP/lần | ☠️ Không khuyến nghị |
| Bỏ Thổ | Kim, Mộc, Thủy, Hỏa | Chuột Thủy (50 con) + Tinh Anh | Tinh Anh turn 9 không bị khắc chế, `Tái Sinh` + `Xác Sống`; mất giảm sát thương lên tường | ⚠️ Rủi ro cao |
| Bỏ Hỏa | Kim, Mộc, Thủy, Thổ | Boss Kim + chuột Kim (20 con) | Boss chỉ nhận 70% sát thương, hồi sinh 960 HP ở turn 15 | ☠️ Không khuyến nghị |

### 10.6. Bốn đội hình mẫu (v1.3)

| Đội hình | Tướng khởi đầu | Tướng triệu hồi thêm (Thẻ Triệu Hồi trong Rương Gỗ) | Đặc điểm |
|---|---|---|---|
| **A — Công (khuyến nghị)** | Mộc Miêu · Thủy Miêu · **Hỏa Miêu** (3 tướng) | **Thổ Miêu** (50%/rương Gỗ) | Có Hỏa Miêu sớm để dọn nhanh turn 10–14; Thổ Miêu cần về trước turn 9. Phù hợp người chơi thích kết thúc turn nhanh |
| **B — Thủ** | Mộc Miêu · **Thổ Miêu** · Thủy Miêu (3 tướng) | **Hỏa Miêu** (50%/rương Gỗ) | Có Thổ Miêu từ đầu (an toàn trước Tinh Anh, giữ tường tốt); Hỏa Miêu đến muộn nhưng vẫn kịp Boss turn 15 |
| **C — Mạo hiểm (giữ Kim)** | Kim Miêu · Mộc Miêu · Hỏa Miêu (3 tướng) | Thổ Miêu (50%/rương Gỗ) | Bỏ Thủy Miêu → chuột Hỏa turn 10–14 không bị khắc chế; chỉ dành cho người muốn thử thách |
| **D — Linh hoạt (2 tướng, v1.3)** | Mộc Miêu · Hỏa Miêu | Rương Gỗ đầu tiên **chắc chắn** có Thẻ Triệu Hồi → chọn **Thổ Miêu** (bắt buộc cho Tinh Anh T9); tướng 4 (Thủy Miêu hoặc Kim Miêu) tùy rương | Đánh đổi 2–3 turn đầu yếu hơn để chọn tướng 3–4 theo diễn biến; phù hợp người đã quen màn |

**Khi Thẻ Triệu Hồi xuất hiện, chọn tướng nào?**

- Nếu **thiếu hệ khắc chế Tinh Anh (Thổ)** → **luôn ưu tiên Thổ Miêu**.
- Nếu **thiếu hệ khắc chế Boss (Hỏa)** → **ưu tiên Hỏa Miêu**.
- Nếu cả hai đều thiếu (khởi đầu không có Thổ lẫn Hỏa) → chọn **Thổ Miêu** trước (vì Tinh Anh ở turn 9 còn Boss ở turn 15; Hỏa Miêu có thể bù bằng buff sát thương toàn đội, còn Tinh Anh `Tái Sinh` thì gần như không thể bù), rồi chờ Thẻ Triệu Hồi tiếp theo cho Hỏa Miêu.
- Nếu **không thiếu hệ nào** → cân nhắc bỏ qua Thẻ (lấy buff) vì mỗi lần triệu hồi tốn 1 lượt chọn rương.

---

## 11. Rương nâng cấp kỹ năng & luật chọn 1/3 trong 30 giây

### 11.1. Nguyên tắc chung

- Giết chuột có **tỉ lệ rớt rương**; rương được **tự động nhặt** và xếp vào hàng đợi.
- Rương được mở ở **Phase Kết Toán** của turn (không mở giữa lúc chiến đấu để tránh ngắt nhịp).
- Mở rương = **bắt buộc chọn đúng 1 trong 3 thẻ** — thẻ buff, hoặc **Thẻ Triệu Hồi Tướng** nếu rương có (v1.3, mục 10.3).
- **Không thể hủy, không thể bỏ qua, không có reroll.**
- **Đồng hồ 30 giây**: hết giờ → **hệ thống chọn ngẫu nhiên** 1 trong 3 thẻ và tự áp dụng.

### 11.2. Tỉ lệ rớt rương & ngân sách rương theo màn (v1.1)

> **v1.1:** Tăng nhẹ tỉ lệ rớt và ngân sách rương để nuôi **tiến hóa 2 bậc** (buff thứ 4 & thứ 9) — xem mục 6.8.

| Nguồn rớt | Loại rương | Tỉ lệ rớt | Ghi chú |
|---|---|---|---|
| Chuột Xác Mộc / Thổ / Thủy / Hỏa / Kim | **Rương Gỗ** | **10%** mỗi con | Rớt khi chuột chết (v1.0: 5%) |
| Kẻ địch mới theo màn (mục 7.7) | **Rương Gỗ** | **12%** | Trâu Thử, Chuột Cấm Vệ, Rồng Thử, Chuột Sứa, Chuột Thông, Chuột Còng, Chuột Xe Ôm, Chuột Ghe |
| Thử Tặc | **Rương Gỗ** | 10% | |
| Chuột Đục Tường | **Rương Gỗ** | 15% | |
| **Tinh Anh (turn 9, và turn 12 từ Màn 4)** | **Rương Bạc** | **100%** | Chắc chắn rớt |
| **Boss (turn 15)** | **Rương Vàng** | **100%** | Chắc chắn rớt |

**Giới hạn:**

| Giới hạn | Giá trị |
|---|---|
| Rương Gỗ tối đa / turn | **1** (rớt xong 1 rương Gỗ thì các chuột còn lại trong turn không rớt rương Gỗ nữa) |
| Rương Gỗ tối đa / màn | Theo **ngân sách rương** bên dưới (6–10) |
| Rương Bạc / Vàng | Không tính vào giới hạn trên (luôn rớt) |
| Thẻ Triệu Hồi (v1.3) | Chỉ chèn vào **Rương Gỗ**, tối đa 1 thẻ/rương — xem mục 10.3 |

**Ngân sách rương buff theo màn:**

| Màn | Rương Gỗ | Rương Bạc (Tinh Anh) | Rương Vàng (Boss) | **Tổng rương** | Tiến hóa kỳ vọng |
|---|---|---|---|---|---|
| M1 — Hà Nội (hướng dẫn) | 6 | 1 (T9) | 1 (T15) | **8** | 1 tướng đạt bậc 1 (4 buff) — dạy tiến hóa lần đầu |
| M2–M3 | 7 | 1 (T9) | 1 (T15) | **9** | 1 tướng bậc 1 + chia đều |
| M4–M6 | 8 | 2 (T9, T12) | 1 (T15) | **11** | 1 tướng bậc 2 (9 buff) **hoặc** 2 tướng bậc 1 |
| M7–M9 | 9 | 2 (T9, T12) | 1 (T15) | **12** | 1 tướng bậc 2 + 3 buff phụ |
| M10 — Hà Nội (cuối) | 10 | 3 (T9, T12, T18) | 1 (T15) | **14** | 1–2 tướng bậc 2 |

> Để đạt **tiến hóa bậc 2** (9 buff riêng cho 1 tướng), người chơi phải dồn phần lớn thẻ vào 1 tướng; luật **"Thẻ Chủ Lực ưu tiên tướng có bộ đếm tiến hóa cao nhất"** (11.5) giúp việc này khả thi mà vẫn do người chơi quyết định.

### 11.3. Ba loại rương buff

| Rương | Nguồn | Số thẻ | Tỉ lệ độ hiếm mỗi thẻ (Thường / Hiếm / Sử Thi) | Bảo đảm |
|---|---|---|---|---|
| **Rương Gỗ** | Chuột thường | 3 | 65% / 30% / 5% | Có thể chứa **1 Thẻ Triệu Hồi Tướng** ở thẻ số 2 (mục 10.3); khi đó chỉ còn 2 thẻ buff |
| **Rương Bạc** (Rương Tinh Anh) | Tinh Anh, turn 9 | 3 | 30% / 55% / 15% | Ít nhất **1 thẻ Hiếm hoặc Sử Thi** |
| **Rương Vàng** (Rương Boss) | Boss, turn 15 | 3 | 10% / 50% / 40% | Ít nhất **1 thẻ Sử Thi** |

### 11.4. Luật chọn 1/3 & đồng hồ 30 giây

| Hạng mục | Quy định |
|---|---|
| Số thẻ hiển thị | **3 thẻ khác nhau** (không trùng) |
| Số thẻ được chọn | **Đúng 1** |
| Cách chọn | Bấm/chạm vào thẻ → áp dụng ngay, đóng modal |
| Hủy / bỏ qua | **Không** cho phép; không có nút đóng |
| Đồng hồ | **30 giây**, đếm ngược theo **thời gian thực** (không bị ảnh hưởng bởi tốc độ 1×/2× của trận đấu) |
| Cảnh báo | Còn **5 giây**: thẻ nhấp nháy viền đỏ + tiếng bíp |
| Hết giờ | Hệ thống chọn **ngẫu nhiên đều** 1 trong 3 thẻ (mỗi thẻ 33,3%) → áp dụng → hiện thông báo *"Hết giờ — Hệ thống đã chọn ngẫu nhiên: [tên buff]"* trong 2 giây |
| Trạng thái game phía sau modal | **Tạm dừng** — không có chuột di chuyển, không có đòn đánh nào được tính trong lúc modal mở |
| Tạm dừng thủ công | Bị **khóa** trong lúc modal mở (không mở được menu Esc) |
| Nhiều rương trong 1 turn | Mở **tuần tự**; mỗi rương có đồng hồ 30 giây riêng |
| Ứng dụng bị thu nhỏ / khóa máy | Đồng hồ **tạm dừng** cùng tiến trình game và tiếp tục khi quay lại |
| Buff làm dài đồng hồ | `util_quan_sat` **Quan Sát Tinh Tường**: +10 giây (tối đa 1 tầng → 40 giây) |
| **Thẻ Triệu Hồi Tướng (v1.3)** | Chọn Thẻ → mở **modal chọn tướng** (tất cả tướng chưa có mặt) — cùng luật: **bắt buộc chọn 1, 30 giây, hết giờ chọn ngẫu nhiên đều**, không hủy |
| **Rương Chiêu Mộ (cũ)** | **Đã hủy bỏ** — không còn modal cố định ở cuối turn 8 |
| **Modal Buff Đặc Biệt (tiến hóa, v1.1)** | Áp dụng **cùng luật 30 giây + chọn ngẫu nhiên đều khi hết giờ**, 3 lựa chọn (xem 6.8) |
| **Thứ tự khi thẻ buff gây tiến hóa** | Chọn thẻ buff → áp dụng buff → **tiến hóa** (đoạn phim 1.2s + modal Buff Đặc Biệt 30s) → mở rương kế tiếp trong hàng đợi |

**Trạng thái đồng hồ (state machine của modal):**

```
OPENING ──► CHOOSING (timer = 30.0, tick mỗi frame)
               ├── người chơi bấm thẻ ──► APPLYING ──► CLOSED
               └── timer ≤ 0 ──► AUTO_RANDOM ──► APPLYING ──► CLOSED
```

---

### 11.5. Luật rút thẻ (draw rules)

| Bước | Quy tắc |
|---|---|
| 1. Xác định pool | Gồm **buff riêng của 4 tướng đang có mặt** + **buff chung** (nguyên tố / thành trì / tiện ích). Không bao giờ xuất hiện buff của tướng không có trong đội |
| 1b. Thẻ Triệu Hồi (v1.3) | Chỉ với **Rương Gỗ**: nếu đội < 4 tướng và còn tướng chưa có mặt → đội < 3: **chắc chắn** có Thẻ Triệu Hồi; đội = 3: **50%**; đội = 4: không. Thẻ Triệu Hồi luôn chiếm **thẻ số 2** (thay 1 thẻ buff). Rương Bạc/Vàng không có Thẻ Triệu Hồi |
| 2. Loại thẻ đã tối đa | Buff đã đạt số tầng tối đa (hoặc buff unique đã nhận) bị loại khỏi pool |
| 3. Thẻ 1 — **Thẻ Chủ Lực** | Luôn là **buff riêng của 1 tướng đang có mặt**, **ưu tiên tướng có bộ đếm tiến hóa cao nhất trong đội** (nhiều tướng bằng điểm → ngẫu nhiên; tướng đó hết buff hợp lệ → chọn tướng kế tiếp theo bộ đếm). Nếu tất cả buff riêng đã tối đa → chuyển thành thẻ chung |
| 4. Thẻ 2 & 3 | Chọn từ toàn pool: **75%** buff riêng của tướng có mặt, **25%** buff chung |
| 5. Độ hiếm | Mỗi thẻ roll độ hiếm theo bảng của loại rương (11.3), sau đó chọn ngẫu nhiên 1 buff hợp lệ thuộc độ hiếm đó |
| 6. Bảo đảm | Rương Bạc: nếu chưa có thẻ ≥ Hiếm → nâng thẻ có độ hiếm thấp nhất lên Hiếm. Rương Vàng: nếu chưa có thẻ Sử Thi → nâng thẻ có độ hiếm thấp nhất lên Sử Thi |
| 7. Khử trùng | 3 thẻ phải khác nhau; nếu trùng → roll lại thẻ trùng |
| 8. Fallback | Nếu pool còn ít hơn 3 thẻ hợp lệ → bổ sung từ các buff chung cơ bản (Sát Ý Nguyên Tố, Gia Cố Tường Thành, Sửa Chữa Khẩn Cấp) vốn không bao giờ cạn |
| 9. Tiến hóa (v1.1) | Khi thẻ buff riêng được áp dụng cho tướng X → bộ đếm tiến hóa của X +1; nếu chạm **4** hoặc **9** → chạy luồng tiến hóa (mục 6.8) **trước khi** mở rương kế tiếp |

### 11.6. Xếp chồng & giới hạn

- Buff dạng số (ví dụ `gen_sat_y`: +8% ATK) **cộng dồn** theo số tầng, tối đa ghi ở cột "Tối đa".
- Buff **Biến thể** (`*_van_the`, độ hiếm Sử Thi) là **unique (tối đa 1 tầng)** và **thay đổi cách hoạt động** của kỹ năng — có thể nhận cùng lúc với các buff cường hóa thường.
- Thẻ buff hiển thị rõ: độ hiếm, tên, tướng áp dụng, hiệu ứng hiện tại → sau khi nhận, và số tầng hiện có (ví dụ `1/3 → 2/3`).
- **v1.1 — liên kết tiến hóa:** mỗi tầng buff riêng của tướng đồng thời là **+1 điểm vào bộ đếm tiến hóa** của tướng đó (mục 6.8). Thẻ buff riêng của tướng đang 3/4 hoặc 8/9 điểm được đánh dấu nhãn **"⚡ Tiến hóa"** để người chơi biết thẻ này sẽ kích hoạt tiến hóa.

### 11.7. Wireframe modal rương buff

```
╔══════════════════════════════════════════════════════════════════════════╗
║                RƯƠNG KỸ NĂNG — GỖ             ⏱ 30s  (●──────────)      ║
║            CHỌN 1 TRONG 3 — hết giờ hệ thống chọn ngẫu nhiên             ║
║  TIẾN HÓA: 🔥 Hỏa Miêu 3/4 — nhận thẻ Hỏa Miêu sẽ TIẾN HÓA BẬC 1         ║
║                                                                          ║
║  ┌────────────────────┐  ┌────────────────────┐  ┌────────────────────┐  ║
║  │ [THƯỜNG] (1/3) ⚡  │  │ [HIẾM]             │  │ [SỬ THI]           │  ║
║  │   TÊN LỬA          │  │   BĂNG HÀ          │  │   PHƯỢNG HOÀNG     │  ║
║  │   CƯỜNG HÓA        │  │   CƯỜNG HÓA        │  │   HỎA VŨ           │  ║
║  │  🔥 Hỏa Miêu       │  │  💧 Thủy Miêu      │  │  🔥 Hỏa Miêu       │  ║
║  │  Sát thương tên    │  │  Đóng băng:        │  │  Mưa Tên Lửa để    │  ║
║  │  lửa +12%          │  │  2.5s → 3.2s       │  │  lại biển lửa 3s   │  ║
║  │  (0/3 → 1/3)       │  │  Sát thương +30%   │  │  60% ATK/giây      │  ║
║  │      [ CHỌN ]      │  │      [ CHỌN ]      │  │      [ CHỌN ]      │  ║
║  └────────────────────┘  └────────────────────┘  └────────────────────┘  ║
║                                                                          ║
║        Không thể bỏ qua · Hết giờ sẽ chọn ngẫu nhiên 1 thẻ               ║
╚══════════════════════════════════════════════════════════════════════════╝
```

> **v1.3 — Thẻ Triệu Hồi:** khi xuất hiện, thẻ số 2 của Rương Gỗ là **Thẻ Triệu Hồi Tướng** (khung vàng, 🐾) thay cho một thẻ buff — xem wireframe & luật ở mục 10.3–10.4.

### 11.8. Ví dụ luồng một turn có rớt rương

```
PHASE CHIẾN ĐẤU (turn 7)
  ├─ Chuột Thổ thứ 2 chết → roll 10% → TRÚNG → Rương Gỗ rớt ra, tự nhặt
  │     → vì đã có 1 rương Gỗ trong turn → các chuột còn lại KHÔNG roll nữa
  └─ Hết chuột → chuyển sang PHASE KẾT TOÁN

PHASE KẾT TOÁN (turn 7)
  ├─ Hàng đợi rương: [Rương Gỗ]
  ├─ Mở Rương Gỗ → rút 3 thẻ:
  │     (1) Tên Lửa Cường Hóa [Thường] — Hỏa Miêu (đang 3/4 điểm tiến hóa → nhãn ⚡)
  │     (2) Băng Hà Cường Hóa [Hiếm] — Thủy Miêu
  │     (3) trùng thẻ (1) → roll lại → Phượng Hoàng Hỏa Vũ [Sử Thi] — Hỏa Miêu
  ├─ Modal hiện, game tạm dừng, đồng hồ 30s bắt đầu
  ├─ t = 18.4s: người chơi bấm thẻ (1) → Tên Lửa Cường Hóa (1/3); Hỏa Miêu 3/4 → 4/4
  ├─ ⚡ TIẾN HÓA BẬC 1 (Hỏa Miêu): phim 1.2s → ngoại hình "Hỏa Miêu – Cung Thủ Lửa"
  ├─ Modal "Buff Đặc Biệt" (3 lựa chọn: Tên Xuyên · Tên Nổ · Ngọn Lửa Bền Bỉ) — 30s
  ├─ t = 0s (hết giờ) → hệ thống chọn ngẫu nhiên "Tên Nổ"
  ├─ Toast "Hết giờ — Hệ thống đã chọn ngẫu nhiên: Tên Nổ"; chiêu chủ động Hỏa Miêu nạp sẵn
  ├─ Hồi +2% HP tường (20 HP)
  └─ Chuyển sang PHASE CHUẨN BỊ turn 8
```

**Ví dụ hết giờ:**

```
  ├─ Modal hiện (Rương Bạc, turn 9) → không có thao tác
  ├─ t = 5.0s: viền 3 thẻ nhấp nháy đỏ + tiếng bíp
  └─ t = 0.0s: AUTO_RANDOM → chọn thẻ số 2 (ngẫu nhiên đều 1/3)
        → áp dụng · toast "Hết giờ — Hệ thống đã chọn ngẫu nhiên: Dây Leo Cường Hóa"
```

### 11.9. Trường hợp biên

| Tình huống | Xử lý |
|---|---|
| Rớt 2 rương trong cùng 1 turn (ví dụ Tinh Anh + 1 rương Gỗ) | Mở tuần tự trong Phase Kết Toán: rương Gỗ trước, rương Bạc sau (hoặc ngược lại — quy định: rương cấp thấp trước) |
| Rương rớt ở turn 20 | Vẫn mở ở Phase Kết Toán turn 20 **trước khi** tính sao kết quả; buff nhận được không còn tác dụng (chỉ mang tính "đã nhận") → ghi chú: rương ở turn 20 vẫn mở theo luật |
| Người chơi chết tường khi rương đang trong hàng đợi | Bỏ toàn bộ hàng đợi, hiện màn hình thua ngay |
| Người chơi đóng ứng dụng khi modal đang mở | Lưu trạng thái modal (kèm thời gian còn lại) vào save; mở lại game → tiếp tục modal với thời gian còn nguyên |
| Pool buff không đủ 3 thẻ | Fallback theo bước 8 của 11.5 |
| Tất cả buff của tướng đã tối đa | Thẻ Chủ Lực tự chuyển thành thẻ chung |
| Buff unique đã nhận | Bị loại khỏi pool, không xuất hiện lại |
| **Thẻ buff làm tướng chạm mốc tiến hóa (4 hoặc 9)** | Chọn thẻ → áp dụng buff → chạy luồng tiến hóa (phim + modal Buff Đặc Biệt 30s) → mới mở rương kế tiếp trong hàng đợi |
| **Tướng đã 9/9 điểm rồi nhận thêm buff riêng** | Vẫn nhận buff bình thường; bộ đếm giữ ở 9/9, không có bậc 3 |
| **Thẻ `gen_tien_hoa` (Cảm Hứng Tiến Hóa)** | +1 điểm cho **mỗi** tướng trong đội; tướng nào chạm mốc sẽ tiến hóa lần lượt theo **thứ tự slot ① → ④** (v1.7) |
| **Hết giờ ở modal Buff Đặc Biệt** | Chọn ngẫu nhiên đều 1 trong 3, áp dụng, toast "Hết giờ — Hệ thống đã chọn ngẫu nhiên: …" tương tự rương |
| **Tiến hóa xảy ra ở turn 20 (rương cuối)** | Vẫn chạy đầy đủ phim + modal chọn buff đặc biệt trước khi tính sao kết quả |
| **Đội đã đủ 4 tướng (v1.3)** | Không còn Thẻ Triệu Hồi; Rương Gỗ chỉ có 3 thẻ buff |
| **Chọn Thẻ Triệu Hồi khi đội có 3 tướng (v1.3)** | Đội lên 4; từ rương kế tiếp Thẻ Triệu Hồi không còn xuất hiện |
| **Thẻ Triệu Hồi có tính điểm tiến hóa không? (v1.3)** | **Không** — không phải buff riêng; tướng mới bắt đầu **0 điểm** |
| **Hết giờ ở modal chọn tướng triệu hồi (v1.3)** | Chọn ngẫu nhiên đều 1 trong các tướng đang hiện, áp dụng, toast "Hết giờ — Hệ thống đã chọn ngẫu nhiên: …" |
| **Chọn Thẻ Triệu Hồi nhưng chưa có slot trống? (không xảy ra, v1.3 · cập nhật v1.7)** | **4 slot ↔ tối đa 4 tướng** → hễ còn tướng để triệu hồi (đội < 4) là **luôn còn slot trống**; tướng mới đặt mặc định theo thứ tự slot **② → ③ → ① → ④** |

---

## 12. Danh sách buff

> **Quy ước:** hiệu ứng ghi theo **mỗi tầng**. Cột "Tối đa" là số tầng tối đa. Các buff ghi *unique* chỉ có 1 tầng và bị loại khỏi pool sau khi nhận.

> **v1.1:** Mỗi tướng có **6 buff riêng** với tổng **14 tầng** (3 Thường ×3 + 2 Hiếm ×2 + 1 Sử Thi ×1) → đủ dư địa đạt **tiến hóa bậc 2 (mốc 9 điểm)** ở mục 6.8.

### 12.1. Buff riêng — Kim Miêu (6 buff · 14 tầng)

| ID | Tên | Độ hiếm | Hiệu ứng mỗi tầng | Tối đa |
|---|---|---|---|---|
| `kim_choang_manh` | Rối Choáng Cường Hóa | Thường | Rối choáng 0.6s → **0.8s** (+0.2s mỗi tầng) và +10% sát thương rối mỗi tầng | 3 |
| `kim_toc_do` | Rối Nhanh | Thường | Tốc độ rối +20% mỗi tầng (2.5 → 3.0 → 3.5 → 4.0 ô/s) | 3 |
| `kim_hoi_gap` | Hồi Gấp | Thường | Nhịp gọi rối −0.2s mỗi tầng (2.0 → 1.4 giây) | 3 |
| `kim_doi_roi` | Đội Rối Cường Hóa | Hiếm | +40% sát thương Đội Rối mỗi tầng; tầng 1 triệu hồi **4 rối** (từ 3) | 2 |
| `kim_xuyen_giap` | Xuyên Giáp | Hiếm | Rối **bỏ qua giáp** (Da Đá / Giáp Kim / Kim Giáp); +10% sát thương mỗi tầng lên Tinh Anh/Boss | 2 |
| `kim_van_the` | **Vạn Rối Kim Quang** (Biến thể) | Sử Thi | Rối Vàng nổ lan **100% sát thương**; mỗi chuột bị rối tiêu diệt giảm 1s hồi chiêu Đội Rối | 1 (unique) |

### 12.2. Buff riêng — Mộc Miêu (6 buff · 14 tầng)

| ID | Tên | Độ hiếm | Hiệu ứng mỗi tầng | Tối đa |
|---|---|---|---|---|
| `moc_day_leo` | Dây Leo Cường Hóa | Thường | +15% sát thương dây leo mỗi tầng; tầng 1 mở rộng bán kính +0.5 ô | 3 |
| `moc_troi_lau` | Trói Lâu | Thường | `Trói` +0.2 giây mỗi tầng (0.8 → 1.4 giây) | 3 |
| `moc_hoi_sinh` | Hồi Sinh Chi Lộ Cường Hóa | Thường | Tầng 1: hồi 8% → **11%** HP tường, hồi chiêu 20s → **17s**; mỗi tầng thêm +3% và −2s (tầng 3: 17%, 13s) | 3 |
| `moc_gai_siet` | Gai Siết | Hiếm | Lần dây leo thứ 4: +30% sát thương mỗi tầng; tầng 1 `Trói` 1.5s → **1.8s** | 2 |
| `moc_sinh_co` | Sinh Cơ Bất Tận | Hiếm | Mỗi chuột Mộc Miêu hạ gục: hồi **1% HP tối đa** tường mỗi tầng | 2 |
| `moc_van_the` | **Rừng Thiêng Hộ Thành** (Biến thể) | Sử Thi | Dây leo lan thêm 2 chuột trong bán kính 2 ô; Hồi Sinh Chi Lộ cho toàn đội **+15% tốc đánh và +15% ATK trong 5 giây** | 1 (unique) |

### 12.3. Buff riêng — Thủy Miêu (6 buff · 14 tầng)

| ID | Tên | Độ hiếm | Hiệu ứng mỗi tầng | Tối đa |
|---|---|---|---|---|
| `thuy_tia_nuoc` | Tia Nước Cường Hóa | Thường | +12% sát thương tia nước mỗi tầng | 3 |
| `thuy_uot_lau` | Ướt Lâu | Thường | `Ướt`: chậm +5% và kéo dài +0.5 giây mỗi tầng (25% → 40%; 2.0 → 3.5s) | 3 |
| `thuy_tia_nhanh` | **Tia Nhanh** (v1.8 — thay `thuy_tam_xa`) | Thường | Nhịp bắn tia nước **−0.15 giây** mỗi tầng (1.3 → 1.15 → 1.0 → 0.85 giây) | 3 |
| `thuy_bang_ha` | Băng Hà Cường Hóa | Hiếm | +30% sát thương và +0.7 giây đóng băng mỗi tầng (2.5 → 3.2 → 3.9s) | 2 |
| `thuy_han_khi` | Hàn Khí | Hiếm | Mục tiêu bị `Ướt`/`Đóng Băng` nhận **+25% sát thương** từ Thủy Miêu mỗi tầng | 2 |
| `thuy_van_the` | **Vĩnh Đông Chi Ngục** (Biến thể) | Sử Thi | Mục tiêu bị đóng băng nhận **+30% sát thương khắc chế từ mọi tướng**; Băng Hà để lại vùng băng 3s gây 60% ATK/giây và làm chậm 30% | 1 (unique) |

---

### 12.4. Buff riêng — Hỏa Miêu (6 buff · 14 tầng)

| ID | Tên | Độ hiếm | Hiệu ứng mỗi tầng | Tối đa |
|---|---|---|---|---|
| `hoa_ten_lua` | Tên Lửa Cường Hóa | Thường | +12% sát thương tên lửa mỗi tầng | 3 |
| `hoa_thieu_dot` | Thiêu Đốt Cường Hóa | Thường | Tầng 1: `Thiêu Đốt` **8% ATK/giây** trong **4 giây**; mỗi tầng thêm +3% ATK/giây | 3 |
| `hoa_toc_ban` | Tốc Bắn | Thường | Nhịp bắn −0.1 giây mỗi tầng (1.4 → 1.1 giây) | 3 |
| `hoa_mua_ten` | Mưa Tên Lửa Cường Hóa | Hiếm | +35% sát thương mỗi tầng; tầng 1: +2 mũi tên (6 → 8), hồi chiêu 18s → **15s** | 2 |
| `hoa_bung_no` | Bùng Nổ | Hiếm | Chuột chết bởi đòn khắc chế của Hỏa Miêu → nổ **40% sát thương đòn đó** lên 2 mục tiêu gần nhất (mỗi tầng +40%) | 2 |
| `hoa_van_the` | **Phượng Hoàng Hỏa Vũ** (Biến thể) | Sử Thi | Mưa Tên Lửa để lại biển lửa 3s gây 60% ATK/giây; mỗi mục tiêu bị `Thiêu Đốt` chết giảm 1s hồi chiêu Mưa Tên Lửa | 1 (unique) |

### 12.5. Buff riêng — Thổ Miêu (6 buff · 14 tầng)

| ID | Tên | Độ hiếm | Hiệu ứng mỗi tầng | Tối đa |
|---|---|---|---|---|
| `tho_da_nang` | Đá Nặng | Thường | +15% sát thương đá mỗi tầng | 3 |
| `tho_chan_dong` | Chấn Động | Thường | Đá nổ gây `Chậm` 20% trong 1.5s (mở ở tầng 1); mỗi tầng +5% chậm và +0.3 giây | 3 |
| `tho_thach_giap` | Thạch Giáp Cường Hóa | Thường | Lá chắn +2% HP tường và nhịp −1.5s mỗi tầng (4% → 6 → 8 → 10%; 8s → 6.5 → 5 → 3.5s) | 3 |
| `tho_thanh_luy` | Thành Lũy Cường Hóa | Hiếm | Giảm sát thương lên tường thêm +4% mỗi tầng (10% → 14% → 18%) | 2 |
| `tho_dia_tran` | Địa Trấn Cường Hóa | Hiếm | +30% sát thương mỗi tầng; tầng 1 đẩy lùi **2 ô** (từ 1 ô) | 2 |
| `tho_van_the` | **Sơn Hà Cố Thủ** (Biến thể) | Sử Thi | Khi tường dưới 40% HP: Thổ Miêu +50% tốc đánh và giảm thêm 15% sát thương lên tường; Địa Trấn gây thêm 80% ATK | 1 (unique) |

### 12.6. Buff chung — Nguyên tố

| ID | Tên | Độ hiếm | Hiệu ứng mỗi tầng | Tối đa |
|---|---|---|---|---|
| `gen_sat_y` | Sát Ý Nguyên Tố | Thường | Toàn đội **+8% ATK** | 5 |
| `gen_than_toc` | Thần Tốc | Thường | Toàn đội **+8% tốc đánh** | 4 |
| `gen_tam_xa` | Tầm Xa | Thường | Toàn đội **+0.5 ô tầm** (tối đa 7 ô = toàn bản đồ); **phần vượt trần chuyển thành +4% sát thương** cho tướng đó (v1.8 — Hỏa/Thủy/Kim nhận +4%/+8% sát thương thay vì tầm) | 2 |
| `gen_tinh_thong` | Tinh Thông Ngũ Hành | Hiếm | **+12% sát thương** khi đòn đánh là khắc chế | 3 |
| `gen_san_tinh_anh` | Săn Tinh Anh | Hiếm | **+15% sát thương** lên Tinh Anh và Boss | 3 |
| `gen_bao_kich` | Bạo Kích Nguyên Tố | Sử Thi | **25% cơ hội gây ×2 sát thương** khi đòn đánh là khắc chế | 1 (unique) |
| `gen_tien_hoa` | **Cảm Hứng Tiến Hóa** (v1.1) | Hiếm | Mỗi tướng trong đội được **+1 điểm tiến hóa** ngay khi nhận (có thể kích hoạt tiến hóa) | 1 (unique) |

### 12.7. Buff chung — Thành trì

| ID | Tên | Độ hiếm | Hiệu ứng mỗi tầng | Tối đa |
|---|---|---|---|---|
| `wall_gia_co` | Gia Cố Tường Thành | Thường | **+150 HP tối đa** của tường và hồi ngay 150 HP | 5 |
| `wall_sua_chua` | Sửa Chữa Khẩn Cấp | Thường | Hồi ngay **12% HP tối đa** của tường (120 HP ở Màn 1) | ∞ (đến khi tường đầy) |
| `wall_gach_da` | Gạch Đá Kiên Cố | Hiếm | Tường nhận **−10% sát thương** | 3 |
| `wall_gai` | Gai Phản Kích | Hiếm | Chuột tấn công tường nhận lại **15 sát thương** mỗi đòn | 3 |
| `wall_hao_nuoc` | Hào Nước Sôi | Sử Thi | Mỗi chuột chạm chân tường nhận **20 sát thương/giây trong 3 giây** | 1 (unique) |

### 12.8. Buff chung — Tiện ích

| ID | Tên | Độ hiếm | Hiệu ứng mỗi tầng | Tối đa |
|---|---|---|---|---|
| `util_van_may` | Vận May | Thường | **+2% tỉ lệ rớt Rương Gỗ** | 3 |
| `util_chuan_bi` | Chuẩn Bị Kỹ Lưỡng | Thường | Đầu mỗi turn hồi thêm **2% HP tối đa** của tường | 3 |
| `util_quan_sat` | Quan Sát Tinh Tường | Hiếm | Đồng hồ chọn rương **+10 giây** (30s → 40s) | 1 (unique) |

### 12.9. Thống kê pool & ghi chú cân bằng

| Độ hiếm | Buff riêng tướng | Buff chung | Tổng |
|---|---|---|---|
| Thường | 15 | 7 | **22** |
| Hiếm | 10 | 6 | **16** |
| Sử Thi | 5 | 2 | **7** |
| **Tổng** | **30** | **15** | **45** |

- **Tổng số tầng buff rương có thể nhận tối đa:** **108 tầng** (70 tầng buff riêng — 14 tầng/tướng × 5 tướng — và 38 tầng buff chung; chưa tính `wall_sua_chua` không giới hạn).
- Mỗi màn nhận **8–14 rương** (mục 11.2) → chạm **7–13%** tổng pool mỗi màn; muốn **tiến hóa bậc 2** phải dồn **9/14 tầng buff riêng** vào đúng 1 tướng.
- **Chiến lược build gợi ý** (màn hình gợi ý khi nhận buff lần đầu):
  - *Build Hỏa diệt Boss:* `hoa_mua_ten` + `hoa_ten_lua` + `hoa_thieu_dot` + `gen_tinh_thong` (9 tầng → tiến hóa bậc 2 Hỏa Miêu).
  - *Build Thủ thành:* `tho_thach_giap` + `tho_thanh_luy` + `wall_gach_da` + `moc_hoi_sinh` + `util_chuan_bi`.
  - *Build Thủy khống chế:* `thuy_tia_nuoc` + `thuy_tia_nhanh` + `thuy_uot_lau` + `thuy_bang_ha` + `gen_than_toc`.
- **Nguyên tắc cân bằng:** mỗi tầng buff riêng ≈ +10–15% sức mạnh của một kỹ năng; buff Sử Thi phải *thay đổi lối chơi* chứ không chỉ cộng số; buff đặc biệt tiến hóa mạnh hơn buff Sử Thi (được thiết kế như "bản nâng cấp cuối").

### 12.10. Buff đặc biệt khi tiến hóa — Bậc 1 (15 buff: mỗi tướng 3 lựa chọn)

> Nhận được khi tướng đạt **4 buff riêng** (mục 6.8). Mỗi lần tiến hóa, người chơi chọn 1 trong 3 buff của tướng đó. **Tất cả là unique**, không nằm trong pool rương và không tính vào bộ đếm tiến hóa.

| ID | Tên | Tướng | Hiệu ứng |
|---|---|---|---|
| `evo_kim_1a` | **Rối Phân Thân** | Kim | Mỗi chu kỳ triệu hồi 2 rối nhỏ (60% ATK, choáng 0.4s); giới hạn rối cùng lúc 4 |
| `evo_kim_1b` | **Rối Tự Nổ** | Kim | Rối khi vỡ (chạm địch hoặc hết thời gian) nổ 60% ATK bán kính 1 ô |
| `evo_kim_1c` | **Rối Xuyên Phá** | Kim | Rối xuyên qua 2 chuột đầu tiên (70% ATK mỗi chuột); chuột đầu bị choáng 0.6s |
| `evo_moc_1a` | **Dây Gai** | Mộc | Chuột bị `Trói` chịu thêm 8% ATK/giây trong 2 giây |
| `evo_moc_1b` | **Trói Khóa Cổng** | Mộc | Chuột bị `Trói` **ở chân tường** không tấn công tường trong thời gian bị trói |
| `evo_moc_1c` | **Mộc Sinh** | Mộc | Dây leo trói trúng từ 2 chuột trở lên → hồi 1% HP tối đa của tường |
| `evo_thuy_1a` | **Tia Đôi** | Thủy | Tia nước bắn thêm 1 tia chéo ±30° (60% sát thương, không gây `Ướt`) |
| `evo_thuy_1b` | **Băng Sương** | Thủy | Mục tiêu bị `Ướt` 2 lần liên tiếp → `Đóng Băng` 0.6 giây |
| `evo_thuy_1c` | **Sóng Thần** | Thủy | Tia nước **không giảm sát thương khi xuyên nhiều mục tiêu** và gây `Ướt` thêm 1 giây (v1.8 — Thủy Miêu đã toàn bản đồ nên bỏ phần +tầm) |
| `evo_hoa_1a` | **Tên Xuyên** | Hỏa | Mũi tên lửa xuyên qua 2 mục tiêu phía sau (50% sát thương mỗi mục tiêu) |
| `evo_hoa_1b` | **Tên Nổ** | Hỏa | Tên Lửa Lớn nổ lan 60% ATK bán kính 1 ô |
| `evo_hoa_1c` | **Ngọn Lửa Bền Bỉ** | Hỏa | `Thiêu Đốt` cộng dồn tối đa 3 lần và không mất khi chuột vào cổng |
| `evo_tho_1a` | **Đá Đôi** | Thổ | Mỗi đòn ném thêm 1 đá nhỏ (50% ATK) vào mục tiêu kế tiếp trong tầm |
| `evo_tho_1b` | **Thành Đá** | Thổ | Lá chắn Thạch Giáp +50% giá trị và hấp thụ cả sát thương bỏ qua giảm sát thương |
| `evo_tho_1c` | **Đất Cứng** | Thổ | Địa Trấn đẩy lùi 2 ô và gây `Choáng` 0.5 giây |

### 12.11. Buff đặc biệt khi tiến hóa — Bậc 2 (15 buff: mỗi tướng 3 lựa chọn)

> Nhận được khi tướng đạt **9 buff riêng** (mục 6.8). Cùng luật chọn 1/3, unique, không nằm trong pool rương.

| ID | Tên | Tướng | Hiệu ứng |
|---|---|---|---|
| `evo_kim_2a` | **Thiên La Kim Võng** | Kim | Rối đi qua để lại lưới kim 2s: chuột trong lưới chịu 50% ATK/giây |
| `evo_kim_2b` | **Rối Khổng Lồ** | Kim | Mỗi 10 giây triệu hồi 1 rối khổng lồ: 300% ATK, choáng 1.5s bán kính 2 ô |
| `evo_kim_2c` | **Kim Thành** | Kim | Tường +200 HP tối đa; mỗi rối vỡ hồi 1% HP tối đa của tường |
| `evo_moc_2a` | **Rừng Thiêng Bao Phủ** | Mộc | Hồi Sinh Chi Lộ hồi thêm 6% HP tường; sau khi dùng, toàn đội −20% hồi chiêu chủ động hiện có |
| `evo_moc_2b` | **Dây Thần Hộ Mệnh** | Mộc | Mỗi 12 giây tự động trói toàn bộ chuột trong **bán kính 3 ô sát tường** (quanh slot của Mộc Miêu) trong 1.5 giây |
| `evo_moc_2c` | **Hoa Rừng** | Mộc | Mỗi chuột bị `Trói` chết: hồi 0.5% HP tường và −0.5s hồi chiêu Hồi Sinh Chi Lộ |
| `evo_thuy_2a` | **Thủy Long** | Thủy | Băng Hà hồi chiêu −4 giây và đóng băng 3.5 giây |
| `evo_thuy_2b` | **Xoáy Nước** | Thủy | Mỗi 10 giây tạo xoáy nước kéo toàn bộ chuột trong tầm bắn lùi lại 2 ô |
| `evo_thuy_2c` | **Sóng Dâng** | Thủy | Tia nước bắn thêm 1 tia chéo ±30° (50% sát thương) |
| `evo_hoa_2a` | **Tên Lửa Đôi** | Hỏa | Mọi đòn bắn kèm 1 tên phụ 50% ATK vào mục tiêu kế tiếp |
| `evo_hoa_2b` | **Biển Lửa** | Hỏa | Mưa Tên Lửa để lại biển lửa 4 giây gây 80% ATK/giây |
| `evo_hoa_2c` | **Hóa Phượng** | Hỏa | Khi tường dưới 30% HP: Hỏa Miêu +60% tốc đánh; mỗi mũi tên trúng thêm 1 mục tiêu kế bên (50% ATK) |
| `evo_tho_2a` | **Núi Lở** | Thổ | Mỗi 15 giây gây 150% ATK lên toàn bộ chuột trong **bán kính 3 ô quanh slot** và đẩy lùi 1 ô (sang phải) |
| `evo_tho_2b` | **Thành Trì Vĩnh Cửu** | Thổ | Tường +300 HP tối đa; giảm thêm 10% sát thương lên tường |
| `evo_tho_2c` | **Đá Sống** | Thổ | Đá nổ để lại bãi đá chông 3 giây: 40% ATK/giây và `Chậm` 30% |

---

## 13. Công thức sát thương & cân bằng

### 13.1. Công thức sát thương lên chuột

```
Sát_thương_cuối = ATK_tướng
                 × Hệ_số_kỹ_năng        // 1.0 đòn đánh thường; 1.6 Tên Lửa Lớn / Rối Vàng; 1.5 Dây leo thứ 4; 1.2 Đội Rối / Mưa Tên Lửa; ...
                 × Hệ_số_Ngũ_Hành       // 0.65 / 0.85 / 1.00 / 1.15 / 1.75
                 × Hệ_số_giảm_sát_thương_địch   // chỉ khi KHÔNG khắc chế: Da Đá 0.80, Giáp Kim 0.75, Kim Giáp 0.70
                 × (1 + Σ %sát_thương_riêng + Σ %sát_thương_chung)
                 × (1 + %khắc_chế)               // Tinh Thông Ngũ Hành, Hàn Khí, Vĩnh Đông Chi Ngục — chỉ khi đòn là khắc chế
                 × (2 nếu Bạo Kích Nguyên Tố kích hoạt)
```

**Thứ tự áp dụng (pipeline):**

```
1. Base = ATK × hệ số kỹ năng (theo từng đòn/bị động; ví dụ Tên Lửa Lớn = 1.6)
2. Kiểm tra Ngũ Hành → elementMultiplier; nếu = 1.75 → đánh dấu isCounter = true
3. Nếu isCounter  → bỏ qua giáp của địch (Da Đá / Giáp Kim / Kim Giáp)
   Nếu !isCounter → nhân giáp của địch
4. Nhân buff sát thương riêng của tướng + buff sát thương chung
5. Nếu isCounter → nhân buff khắc chế; roll bạo kích (nếu có)
6. Trừ HP; nếu isCounter → gắn dấu Khắc Chế và xử lý hiệu ứng (chặn hồi sinh, ngắt Tái Sinh)
```

**Ghi chú v1.1 (kỹ năng mới):**

- Sát thương **xuyên/lan** (Tia Nước, Đá Nổ, Mưa Tên Lửa) tính hệ số Ngũ Hành **riêng cho từng mục tiêu** — một tia nước có thể ×1.75 với chuột Hỏa này nhưng ×0.65 với chuột Thổ đứng cùng hàng.
- Hiệu ứng theo thời gian (Thiêu Đốt, biển lửa, bãi đá chông, lưới kim): dùng hệ số Ngũ Hành của **nguồn gây** với từng mục tiêu, **không** kích hoạt bạo kích.
- **Rối kim loại**: sát thương tính theo ATK của Kim Miêu tại thời điểm rối **va chạm** (không phải lúc triệu hồi).
- `Trói`, `Choáng`, `Đóng Băng`, `Đẩy lùi` **không** gây sát thương.

### 13.2. Công thức sát thương lên tường thành

```
WDM_thực = WDM_loại
         × (1 − giảm_từ_Thổ_Miêu)          // 0.10; +0.04 mỗi tầng Thành Lũy Cường Hóa (Hiếm, tối đa 2 tầng → 0.18)
         × (1 − 0.10 × tầng_Gạch_Đá)       // tối đa ×0.70
```

- Các nguồn **bỏ qua giảm sát thương (true WDM)**: `Thiêu Đốt` (chuột Hỏa), `Tự Nổ` (Đục Tường), `Chấn Động Thành` & `Sóng Thủy Triều` (Tinh Anh/Boss).
- Lá chắn (`Thạch Giáp`) hấp thụ trước HP; gai phản kích (`Gai Phản Kích`) và `Hào Nước Sôi` gây sát thương lên chuột chứ không ảnh hưởng WDM.

### 13.3. Ví dụ tính sát thương

| Tình huống | Phép tính | Kết quả |
|---|---|---|
| Hỏa Miêu (52 ATK) — Cung Tên Lửa đòn thường lên **Boss Kim** | 52 × 1.0 × **1.75** (khắc chế, bỏ qua Kim Giáp) | **91.0** |
| Hỏa Miêu đòn thường lên Boss Kim, có `gen_tinh_thong` 1 tầng (+12%) | 91 × 1.12 | **101.9** |
| Mộc Miêu (28 ATK) — Dây Leo đòn thường lên **chuột Thổ** | 28 × **1.75** (bỏ qua Da Đá) | **49.0** (+ bán kính 1 ô) |
| Thủy Miêu (34 ATK) — Tia Nước trúng 3 chuột Hỏa trên cùng đường tia | mỗi mục tiêu 34 × **1.75** = 59.5 | **59.5 × 3 = 178.5** |
| Hỏa Miêu đòn thứ 3 — Tên Lửa Lớn (160%) lên **chuột Thủy** (bị khắc) | 52 × 1.6 × **0.65** | **54.1** |
| Kim Miêu (40 ATK) — Rối Vàng (160%) lên **chuột Mộc** | 40 × 1.6 × **1.75** | **112.0** |
| Thổ Miêu (30 ATK) — Đá Nổ trúng 3 chuột Thủy (bán kính 1 ô) | mỗi mục tiêu 30 × **1.75** = 52.5 | **52.5 × 3 = 157.5** |
| Chuột Xác Hỏa đánh tường, có Thổ Miêu (không buff) | 14 × (1 − 0.10) | **12.6** mỗi đòn (+ 3/giây thiêu đốt) |
| Chuột Đục Tường chạm cổng | 60 (true WDM) | **60** |

### 13.4. DPS đội hình & mục tiêu thời lượng turn

- Tổng DPS thô đội A (Mộc 15.6 + Thủy 26.2/mục tiêu + Hỏa 47 + Thổ 18.8) ≈ **107 – 160** (tùy Tia Nước/Đá Nổ trúng 1 hay nhiều mục tiêu); đã tính `Choáng`/`Trói` là giá trị khống chế, chưa quy đổi DPS.
- Sau khi nhân hệ số khắc chế trung bình (×1.25 – ×1.45) và buff (8–14 rương): **≈ 170 – 280 DPS** vào giữa/cuối màn, chưa kể buff đặc biệt tiến hóa (có thể cộng thêm ~20–40% ở tướng được dồn buff).

| Nhóm turn | Tổng HP | DPS kỳ vọng | Thời gian dọn (ước tính) | Thời lượng turn mục tiêu (v1.2) |
|---|---|---|---|---|
| 1–3 | 540 – 840 | 90 – 110 | 5 – 8s | **7 – 9 giây** |
| 4–8 | 1.170 – 1.550 | 110 – 140 | 9 – 13s | **9 – 12 giây** |
| **9 (Tinh Anh)** | **2.700** | 170 – 200 | 14 – 16s | **14 – 17 giây** |
| 10–14 | 880 – 1.630 | 150 – 180 | 6 – 10s | **9 – 12 giây** |
| **15 (Boss)** | **6.020** | 210 – 280 | 22 – 28s | **22 – 28 giây** |
| 16–19 | 960 – 2.100 | 180 – 240 | 6 – 12s | **10 – 13 giây** |
| 20 | 2.320 | 200 – 260 | 9 – 12s | **13 – 17 giây** |
| **Tổng 20 turn** | **31.830** | — | — | **≈ 200 – 260 giây (3,3 – 4,3 phút)** |

> Đây là **mục tiêu thiết kế** để tinh chỉnh, không phải kết quả mô phỏng tuyệt đối. Cộng thêm Bảng Tình Báo + chọn tướng (25–35 giây), rương (8–14 rương) và tiến hóa → **cả màn ≈ 5–6 phút** (mục 3.4). Khi playtest, ghi lại thời lượng turn thực tế và điều chỉnh HP/WDM theo bảng này.

### 13.5. Ngân sách tổn thất tường thành (mục tiêu)

| Chỉ số | Mục tiêu |
|---|---|
| HP tường khởi đầu | 1.000 |
| Tổng HP tường hồi được trong màn (2%/turn × 20 + hồi từ buff/Mộc Miêu) | ~400 – 700 |
| Tổn thất tường mục tiêu khi chơi **đúng đội hình & khắc chế** | 100 – 350 (kết thúc ≥ 65–90% HP) |
| Tổn thất tường mục tiêu khi chơi **thiếu 1 hệ** | 400 – 700 |
| Ngưỡng thua thường gặp | Sai làn (không có tướng phủ) + bỏ Mộc Miêu ở khúc Thổ |

### 13.6. Scale theo màn chơi & độ khó

> **v1.1:** Với chiến dịch 10 màn (mục 21), dùng **bảng scale tuyến tính ở mục 21.1** (×1.00 → ×1.50) thay cho công thức dưới đây. Công thức dưới giữ lại cho chế độ vô tận/các màn mở rộng.

**Scale theo số màn (Màn 1 → Màn n):**

| Tham số | Công thức | Màn 1 | Màn 2 | Màn 3 |
|---|---|---|---|---|
| HP chuột thường | × (1 + 0,25 × (n − 1)) | 1.00 | 1.25 | 1.50 |
| HP Tinh Anh / Boss | × (1 + 0,30 × (n − 1)) | 1.00 | 1.30 | 1.60 |
| WDM | × (1 + 0,12 × (n − 1)) | 1.00 | 1.12 | 1.24 |
| HP tường tối đa | Cố định | 1.000 | 1.000 | 1.000 |
| Số turn / mốc Tinh Anh / Boss | Cố định | 20 / 9 / 15 | 20 / 9 / 15 | 20 / 9 / 15 |

> Giả định màn sau người chơi có nâng cấp ngoài màn (mục 16.1) tương ứng với tốc độ tăng HP ở trên.

**Độ khó (tùy chọn):**

| Độ khó | HP chuột | WDM | Đồng hồ rương | Tình báo trước trận | Tỉ lệ rớt Rương Gỗ |
|---|---|---|---|---|---|
| **Thường** (mặc định) | ×1.0 | ×1.0 | **30s** | Đầy đủ 20 turn + chi tiết | **10%** |
| Khó | ×1.25 | ×1.15 | 20s | Đầy đủ hệ, ẩn chỉ số chi tiết (HP/WDM) | **8%** |
| Địa Ngục | ×1.50 | ×1.30 | 15s | Chỉ hiện turn kế tiếp (như trong trận) | **6%** |

> Ở mọi độ khó, người chơi **vẫn luôn** được xem thành phần và hệ của từng turn trước khi chọn tướng khởi đầu (điều kiện tiên quyết của thiết kế).

---

## 14. UI/UX & Wireframe

### 14.1. Danh sách màn hình

| Mã | Màn hình | Mục đích |
|---|---|---|
| S1 | Title / Chọn màn | Vào màn, hiển thị sao đã đạt, độ khó |
| S2 | Stage Intro | Giới thiệu màn, mục tiêu, số turn |
| S3 | **Bảng Tình Báo** | Xem kẻ địch 20 turn trước trận (mục 9) |
| S4 | **Chọn tướng khởi đầu** | Chọn tối đa 3/5 tướng |
| S5 | **Phase Chuẩn Bị** (trong trận) | Xem tình báo turn kế, xếp tướng, bắt đầu turn |
| S6 | **Phase Chiến Đấu** | HUD trận đánh |
| S7 | **Modal Rương buff** | Chọn 1/3 trong 30 giây |
| S8 | **Modal chọn tướng triệu hồi** (v1.3) | Hiện khi chọn Thẻ Triệu Hồi: chọn 1 trong các tướng chưa có mặt (30 giây) |
| S9 | Phase Kết Toán | Hàng đợi rương, hồi tường, chuyển turn |
| S10 | Tạm dừng | Cài đặt, thoát màn |
| S11 | Kết quả | Thắng/Thua, sao, thống kê |
| **S12** | **Tiến hóa & Modal Buff Đặc Biệt** (v1.1) | Đoạn phim đổi ngoại hình 1.2s + chọn 1/3 buff đặc biệt trong 30 giây |
| **S13** | **Hồ sơ Mèo** (v1.1) | Sưu tầm 3 hình thái (gốc / tiến hóa 1 / tiến hóa 2) của 5 tướng |

### 14.2. Wireframe S4 — Chọn 3 tướng khởi đầu

```
┌───────────────────────────── CHỌN 3 TƯỚNG KHỞI ĐẦU ─────────────────────────────┐
│  ĐÃ CHỌN: 2/3        [Xem lại Bảng Tình Báo]         [XÁC NHẬN] (bật khi chọn ≥1)  │
│                                                                                  │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────┐ ┌──────────────┐ ┌────────┐  │
│  │  [HỆ KIM]    │ │  [HỆ MỘC]    │ │  [HỆ THỦY]   │ │  [HỆ HỎA]    │ │[HỆ THỔ]│  │
│  │  Kim Miêu    │ │  Mộc Miêu    │ │  Thủy Miêu   │ │  Hỏa Miêu    │ │Thổ Miêu│  │
│  │  Rối kim loại│ │  Dây leo     │ │  Tia nước    │ │  Cung tên lửa│ │Ném đá  │  │
│  │  ATK 40 · C  │ │  ATK 28 · AoE│ │  ATK 34 · Xuyên│ │ ATK 52 · 8 ô │ │ATK30·6ô│  │
│  │  Khắc: Mộc   │ │  Khắc: Thổ   │ │  Khắc: Hỏa   │ │  Khắc: Kim   │ │Khắc:Thủy│ │
│  │  Điểm KC: 57 │ │  Điểm KC: 50 │ │  Điểm KC: 50 │ │  ✓ Diệt Boss│ │ĐiểmKC:65│ │
│  │  0/4 · 0/9   │ │  0/4 · 0/9   │ │  0/4 · 0/9   │ │  0/4 · 0/9   │ │0/4·0/9 │  │
│  │  [ CHỌN ✓ ]  │ │  [ CHỌN ]    │ │  [ CHỌN ]    │ │  [ CHỌN ]    │ │[CHỌN]  │  │
│  └──────────────┘ └──────────────┘ └──────────────┘ └──────────────┘ └────────┘  │
│  Gợi ý: "Bạn chưa có hệ khắc chế Tinh Anh turn 9 (Thủy) → nên có Thổ Miêu"        │
└──────────────────────────────────────────────────────────────────────────────────┘
```

### 14.3. Wireframe S5 — Phase Chuẩn Bị

```
┌───────────────────────────────────────────────────────────────────────────────────────┐
│ TURN 13 / 20            TƯỜNG ████████████░░░░ 720 / 1000           [II] [1×]         │
├─────────────────────────┬─────────────────────────────────────────────────────────────┤
│  TÌNH BÁO TURN 13       │  TƯỜNG          SÂN (sâu 7 ô)              XUẤT QUÂN (bên phải)│
│  Hỏa ×6 · Thủy ×6        │  ║ ①  🐱       ◄──  đi thẳng sang trái  ◄──  ● ● ●  Bắc      │
│  Vùng: Bắc ×4            │  ║ ②  🐱            (có thể chéo)             ● ● ●  Giữa     │
│  Giữa ×4 · Nam ×4        │  ║ ③                                         ● ● ●  Nam      │
│  ⚠️ Cần khắc chế: Thủy,Thổ│  ║ ④                                                    │
│  [Xem toàn bộ 20 turn]  │  (dải xanh = tầm bắn theo chiều sâu · tia vàng = rối 7 ô, sang phải)  │
│                         │                                                             │
│  TƯỚNG (2/4 đang đặt)   │  BUFF ĐÃ CÓ: 5        ┌───────────────────────────┐         │
│  • Thủy Miêu → SLOT① ⚡3/4│                      │  [ BẮT ĐẦU TURN (3s) ]   │         │
│  • Hỏa Miêu  → SLOT② ⚡7/9│  TIẾN HÓA: Hỏa Miêu 7/9 · Thủy Miêu 3/4              │
└─────────────────────────┴─────────────────────────────────────────────────────────────┘
```

> **v1.7:** Tường thành vẽ ở **dải bên TRÁI** khung hình (4 slot ①–④ xếp 1 hàng dọc); vùng xuất quân & mũi tên chuột ở **bên PHẢI**, hướng sang trái. Khi kéo tướng, **cả 4 slot sáng lên** để người chơi thả vào 1 trong 4 vị trí; thả vào slot đã có tướng → hoán đổi.

### 14.4. Wireframe S6 — Phase Chiến Đấu

```
┌───────────────────────────────────────────────────────────────────────────────────────┐
│ TURN 9 / 20  ⚠️ TINH ANH      TƯỜNG ██████░░░░░░ 612 / 1000         [II] [1×][2×]     │
│ ── Boss (chỉ turn 15) ──  CHUỘT VƯƠNG KIM GIÁP ██████████████████░░░░ 2.150/3.200     │
├───────────────────────────────────────────────────────────────────────────────────────┤
│  TƯỜNG  🐱① · 🐱② · 🐱③            (slot ④ trống — 3/4 tướng đang đặt)                │
│  SÂN    ◄── 🐭●    ◄── 🐭●(TINH ANH)    ◄── 🐭●    (đi vào từ cạnh PHẢI, sang TRÁI)   │
│         ◄── 🐭●        ◄── 🐭●                                                       │
│         (mũi tên ← = đường đi chéo của chuột từ phải sang trái tới điểm trên tường)    │
├───────────────────────────────────────────────────────────────────────────────────────┤
│ [1 Kim Miêu ⚡3/4 ▓▓░] [2 Mộc Miêu ▓▓▓] [3 Thủy Miêu ⚡7/9 ▓▓░] [4 Hỏa Miêu ▓▓░]      │
└───────────────────────────────────────────────────────────────────────────────────────┘
```

- Số sát thương bay lên: màu **vàng + ⚔** khi khắc chế, màu trắng khi thường, màu xám khi bị khắc.
- HP tường < 250: viền đỏ nhấp nháy + âm thanh cảnh báo.

### 14.5. Wireframe S12 — Tiến hóa & Modal Buff Đặc Biệt (v1.1)

```
   ⚡ HỎA MIÊU TIẾN HÓA — BẬC 1 ⚡           (đoạn phim 1.2s · bấm để bỏ qua)
   ┌──────────────────────┐          ┌──────────────────────────┐
   │   Hình thái gốc      │  ───►    │  Hỏa Miêu – Cung Thủ Lửa │
   │   Mỹ lông ngắn cam   │          │  Cung lửa, tên xanh lửa  │
   └──────────────────────┘          └──────────────────────────┘

╔══════════════════════════════════════════════════════════════════════════╗
║       ⚡ BUFF ĐẶC BIỆT — TIẾN HÓA BẬC 1 (Hỏa Miêu)     ⏱ 30s            ║
║          CHỌN 1 TRONG 3 — hết giờ hệ thống chọn ngẫu nhiên               ║
║  ┌──────────────────────┐ ┌──────────────────────┐ ┌──────────────────┐  ║
║  │      TÊN XUYÊN       │ │        TÊN NỔ       │ │ NGỌN LỬA BỀN BỈ  │  ║
║  │ Tên lửa xuyên qua    │ │ Tên Lửa Lớn nổ lan   │ │ Thiêu Đốt cộng   │  ║
║  │ 2 mục tiêu (50% mỗi  │ │ 60% ATK bán kính 1 ô │ │ dồn tối đa 3 lần │  ║
║  │ mục tiêu)            │ │                      │ │                  │  ║
║  │      [ CHỌN ]        │ │      [ CHỌN ]        │ │    [ CHỌN ]      │  ║
║  └──────────────────────┘ └──────────────────────┘ └──────────────────┘  ║
║          Không thể bỏ qua · Hết giờ sẽ chọn ngẫu nhiên 1 buff           ║
╚══════════════════════════════════════════════════════════════════════════╝
```

### 14.6. Wireframe S11 — Kết quả

```
╔════════════════════════════════════════════════════════╗
║                   CHIẾN THẮNG!                         ║
║                 ★ ★ ★   (3/3 sao)                      ║
║  Tường thành còn: 812 / 1.000 (81%)                    ║
║  Chuột đã hạ: 229 (Tinh Anh ✔ · Boss ✔)                ║
║  Thời gian: 14:32      Rương buff: 11                   ║
║  Tiến hóa: ⚡⚡ Hỏa Miêu (bậc 2) · ⚡ Thủy Miêu (bậc 1)  ║
║  [ CHƠI LẠI ]                         [ MÀN TIẾP → ]     ║
╚════════════════════════════════════════════════════════╝
```

### 14.7. Phản hồi UX (juice) & khả năng truy cập

| Hạng mục | Quy định |
|---|---|
| Trúng đòn | Nhấp nháy sprite 0.1s, số sát thương bay lên, camera rung nhẹ khi khắc chế (tùy chọn tắt) |
| Chỉ báo khắc chế | Biểu tượng ⚔ + màu vàng; mục tiêu bị khắc chế hiện vòng sáng đỏ quanh chân |
| Tường bị đánh | Rung màn hình nhẹ + mảnh gạch vụn; dưới 25% HP: viền đỏ + âm thanh |
| Hướng dẫn lần đầu | 4 tooltip: (1) Ngũ Hành ở màn chọn tướng, (2) đọc vùng xuất quân trên tình báo + **chọn 1 trong 4 slot** trên tường thành để đặt tướng (v1.7), (3) luật rương 30 giây, (4) tiến hóa khi chạm buff thứ 4 |
| Khống chế (v1.1) | `Trói` = dây leo quấn chân; `Choáng` = vòng sao xoay trên đầu; `Đóng Băng` = lớp băng xanh; `Chậm` = vệt nước dưới chân |
| Kỹ năng đặc trưng (v1.1) | Rối kim loại đi bộ có bóng đổ; tia nước là vệt sáng xuyên hàng; dây leo trồi từ đất kèm bụi; đá tảng có quỹ đạo parabol; tên lửa có đuôi lửa |
| Phong cách hình ảnh (v1.4) | Nhân vật & đạo cụ = **nét mực vẽ tay** (viền nâu đen 2–3 px, bóng gạch chéo kiểu Don't Starve Together); hậu cảnh = **màu nước Ghibli** (trời, mây, cây, phố). Hiệu ứng kỹ năng dùng **cùng nét mực** với nhân vật — không neon, không particle 3D (mục 22.2) |
| Tạo hình nhân hóa (v1.4) | Mọi mèo & chuột **đứng thẳng, mặc quần áo người**; **mặt + đuôi luôn hiện**. Đòn đánh/va chạm hiển thị ở thân người, không đổi sang dáng thú bốn chân; chuột chết ngã kiểu người, đuôi rũ (mục 22.3) |
| Giới tính & xưng hô (v1.5) | Giới tính tướng: **Mộc Miêu, Thủy Miêu = nữ** · **Kim Miêu, Hỏa Miêu, Thổ Miêu = nam**; text UI xưng **"cô"** / **"chú"** tương ứng; có thể gắn ký hiệu ♀ / ♂ nhỏ cạnh tên trên thẻ tướng và chân dung (mục 6.x, 22.3 H8) |
| Tiến hóa (v1.1) | Phim 1.2s (bỏ qua được) + nhạc hiệu riêng + đổi sprite; chân dung tướng đã tiến hóa có viền vàng |
| Bộ đếm tiến hóa (v1.1) | Hiện `3/4 → Tiến hóa 1` trên chân dung & thẻ tướng; nhãn **⚡ Tiến hóa** trên thẻ buff sắp kích hoạt |
| Mù màu | Mỗi hệ có **hình dạng biểu tượng riêng** (không chỉ màu): Kim ▲, Mộc ✿, Thủy ●, Hỏa ◆, Thổ ■ |
| Giảm chuyển động | Tắt rung màn hình, giảm hiệu ứng hạt |
| Cỡ chữ | 3 mức: Nhỏ / Vừa / Lớn |
| Tự động dùng chiêu | Tùy chọn trong S10, mặc định TẮT |
| Ngôn ngữ | Tiếng Việt (mặc định), có khóa chuỗi để bản địa hóa |

---

## 15. Thắng/Thua & Đánh giá sao

### 15.1. Điều kiện

| Kết quả | Điều kiện | Thời điểm kiểm tra |
|---|---|---|
| **THẮNG** | Sống sót hết **turn 20**: toàn bộ chuột của turn 20 bị tiêu diệt và HP tường > 0 | Kết thúc Phase Chiến Đấu turn 20 (sau khi mở hết rương của turn 20) |
| **THUA** | HP tường ≤ 0 | Ngay lập tức, bất kỳ lúc nào trong trận |

### 15.2. Bảng sao

| Sao | Điều kiện (HP tường còn lại khi thắng) | Ghi chú |
|---|---|---|
| ★★★ | **≥ 70%** (≥ 700 / 1.000) | Danh hiệu "Thành trì bất diệt" |
| ★★ | **≥ 40%** (≥ 400 / 1.000) | |
| ★ | **> 0%** | Thắng sát nút cũng được 1 sao |
| — | Thua | 0 sao, không mở khóa màn kế |

### 15.3. Màn hình thua & gợi ý

- Hiển thị: **thua ở turn nào**, tổng sát thương lên tường theo từng hệ, hệ nào không bị khắc chế.
- Gợi ý tự động (1–2 dòng), ví dụ:
  - *"Bạn thiếu hệ khắc chế chuột Thủy ở turn 9 (Tinh Anh). Hãy chọn Thổ Miêu."*
  - *"Làn Hạ không có tướng phủ sóng ở 2 đợt cuối turn 17."*
  - *"Phần lớn rương đã hết giờ — hệ thống chọn ngẫu nhiên; hãy chọn buff sớm hơn."*
  - *"Bạn chưa đạt tiến hóa nào — hãy dồn buff riêng vào 1 tướng để chạm mốc 4."*
- Nút: **[CHƠI LẠI]** (về Bảng Tình Báo, giữ nguyên độ khó) · **[VỀ MENU]**.

### 15.4. Thách thức phụ (thành tựu, không ảnh hưởng thắng thua)

| Tên | Điều kiện |
|---|---|
| *Không một móng vuốt* | Thắng với 4 tướng đều đạt tối thiểu 1 buff riêng |
| *Tường nguyên vẹn* | Kết thúc với HP tường ≥ 95% |
| *Cân bằng tuyệt đối* | Không bỏ hệ nào khỏi "bị khắc chế" ở các turn có Tinh Anh/Boss — tức vẫn thắng dù thiếu 1 hệ |
| *Bàn tay thép* | Không để rương nào hết giờ trong cả màn |
| *Thợ săn Tinh Anh* | Hạ Tinh Anh bằng đòn khắc chế cuối cùng (không cho `Xác Sống`) |

---

## 16. Tiến trình & mở rộng

### 16.1. Tiến trình ngoài màn chơi (đề xuất)

| Hạng mục | Nội dung |
|---|---|
| Sao | Dùng để mở khóa màn kế tiếp (Màn 2 cần ≥ 1★, Màn 3 cần ≥ 4★ tổng…) |
| **Mảnh Mèo** | Thắng màn nhận Mảnh Mèo theo số sao; dùng nâng cấp vĩnh viễn nhẹ: +2% ATK hoặc +2% hiệu ứng kỹ năng mỗi cấp (tối đa 10 cấp) |
| **Nâng cấp Tường** | +50 HP tường tối đa mỗi cấp (tối đa 5 cấp) — dùng để bù khi scale màn tăng |
| Không có | Không bán buff, không loot box, không nạp tiền ảnh hưởng sức mạnh |

> Các nâng cấp ngoài màn chỉ mang tính **bù trừ** cho scale màn (mục 13.6), không tạo lợi thế áp đảo: chênh lệch tối đa ~20% sức mạnh.

### 16.2. Mở rộng trong tương lai

- **Màn chơi mở rộng ngoài 9 thành phố:** thêm màn theo tỉnh/thành khác (Cố đô Hoa Lư, Tây Ninh, An Giang, Hạ Long…) hoặc màn sự kiện theo mùa (Tết, Trung thu).
- **Tinh Anh thứ hai:** đã đưa vào thiết kế chính thức từ **Màn 4** (turn 12); bản mở rộng có thể thêm Tinh Anh thứ ba ở Màn 11+.
- **Biến thể sân đấu:** làn dài 12 ô, có vật cản chia làn; cổng phụ có HP riêng.
- **Tiến hóa bậc 3 (đề xuất tương lai):** khi đạt 14 điểm tiến hóa (tối đa pool hiện tại) — chỉ mở ở chế độ "Vô tận".
- **Mèo ẩn (hệ kép):** 1 tướng mang 2 hệ (ví dụ Kim–Thủy) — chỉ mở ở chế độ sau.
- **Chế độ "Tình báo mù":** chỉ được xem hệ của Tinh Anh/Boss, còn lại phải suy luận.
- **Bảng xếp hạng thời gian:** so sánh thời gian hoàn thành màn giữa người chơi.

### 16.3. Chỉ số theo dõi khi phát hành (telemetry đề xuất)

| Chỉ số | Ý nghĩa |
|---|---|
| Tỉ lệ chọn 3 tướng đầu (theo tổ hợp) | Kiểm tra xem người chơi có bỏ Kim như dự kiến không |
| Tỉ lệ thắng theo đội hình | Cân bằng đội hình A/B/C |
| Tỉ lệ chọn tướng ở Rương Chiêu Mộ | Kiểm tra Thổ Miêu có bị ép quá mức không |
| Tỉ lệ rương hết giờ (auto-random) | Đo mức độ khó của lựa chọn 1/3 |
| Turn thua trung bình | Xác định điểm nghẽn thực tế (kỳ vọng: 9, 15) |
| HP tường còn lại trung bình khi thắng | Đánh giá độ khó tổng thể |

---

## 17. Ghi chú kỹ thuật (state machine, data schema, RNG)

### 17.1. Game state machine

```
BOOT
 └─► TITLE ──► STAGE_INTRO ──► INTEL_BRIEF ──► TEAM_DRAFT
                                                  │ (xác nhận 1–3 tướng)
                                                  ▼
                                        ┌──► TURN_PREP (turn = 1)
                                        │        │ [Bắt Đầu Turn]
                                        │        ▼
                                        │    TURN_COMBAT ──(wall.hp ≤ 0)──► RESULT_LOSE
                                        │        │ (hết chuột)
                                        │        ▼
                                        │    TURN_SETTLE
                                        │        ├─► MODAL_CHEST (lặp cho từng rương trong hàng đợi)
                                        │        │       └─► MODAL_SUMMON (khi chọn Thẻ Triệu Hồi — 30s)
                                        │        ├─► MODAL_EVO_SPECIAL (khi chạm mốc tiến hóa — 30s)
                                        │        ├─► (turn == 20) ──► RESULT_WIN
                                        │        └─► turn + 1 ──► TURN_PREP
                                        └────────────────────────────────────────────┘

PAUSED: là overlay chồng lên TURN_PREP / TURN_COMBAT; **không** được phép khi đang ở MODAL_CHEST / MODAL_SUMMON / MODAL_EVO_SPECIAL
(v1.3: đã bỏ MODAL_RECRUIT — Rương Chiêu Mộ không còn tồn tại)
```

### 17.2. Pseudocode điều phối turn & rương

```
function startTurn(n):
    turn = n
    state = TURN_PREP
    spawnQueue = buildSpawnQueue(STAGE.turns[n])       // dựa trên bảng 8.1
    chestDroppedThisTurn = false
    for cat in team: cat.activeCooldown = 0            // nạp sẵn đầu turn

function onPrepConfirm():                               // người chơi bấm "Bắt Đầu Turn"
    state = TURN_COMBAT
    combatClock = 0

function tickCombat(dt):                                // dt cố định = 1/60 giây
    spawnDueEnemies(spawnQueue, combatClock)
    updateEnemies(dt)        // đi thẳng tới điểm ngẫu nhiên trên tường; chạm tường (x ≤ 0,5) → dừng và đánh tường
    updateCats(dt)           // tìm mục tiêu → tấn công → xử lý bị động/chủ động
    updateStatuses(dt)       // Thiêu Đốt, Ướt, Đóng Băng, Choáng, Trói, Tái Sinh, Lá chắn
    if (wall.hp <= 0) return lose()
    if (spawnQueue.isEmpty() && enemies.isEmpty()) endCombat()

function onEnemyKilled(e):
    if (e.isBoss)        chestQueue.push(BOSS_CHEST)
    else if (e.isElite)  chestQueue.push(ELITE_CHEST)
    else {
        if (woodChestsDroppedThisStage >= 5) return
        if (chestDroppedThisTurn) return
        if (rng.next() < e.chestDropChance) {
            chestQueue.push(WOOD_CHEST)
            chestDroppedThisTurn = true
            woodChestsDroppedThisStage += 1
        }
    }

function endCombat():
    state = TURN_SETTLE
    while (!chestQueue.isEmpty()) openNextChestModal()   // mỗi modal 30s, tuần tự
    // v1.3: KHÔNG còn Rương Chiêu Mộ — triệu hồi xử lý ngay trong chooseCard()
    healWall(0.02 * wall.maxHp)
    if (turn == 20) return win()
    startTurn(turn + 1)

// ---- Modal rương ----
function openChest(chest):
    modal = {
        cards: rollChestCards(chest),                    // 3 thẻ khác nhau (11.5)
        timer: 30 + (hasBuff('util_quan_sat') ? 10 : 0),
        warned: false
    }
    gamePaused = true

function onModalTick(dt):                                // dt là thời gian THỰC
    if (modal == null) return
    modal.timer -= dt
    if (!modal.warned && modal.timer <= 5) { modal.warned = true; sfx.warn(); ui.pulse() }
    if (modal.timer <= 0) {
        idx = rng.nextInt(0, modal.cards.length - 1)     // ngẫu nhiên đều
        chooseCard(modal.cards[idx], bySystem = true)
    }

function chooseCard(card, bySystem = false):
    if (card.type == "SUMMON") {                         // v1.3 — Thẻ Triệu Hồi Tướng
        modal = null
        candidates = catsNotInTeam()                     // 1–3 tướng chưa có mặt
        openForcedChoiceModal(candidates, timer = 30, onPick = (cat) => {
            team.push(cat)                               // tổng đội ≤ 4
            autoAssignSlot(cat)                          // ② → ③ → ① → ④ (v1.7 — 4 slot)
            toast("Đã triệu hồi: " + cat.name)
        })
        return
    }
    applyBuff(card)                                      // tăng tầng hoặc kích hoạt biến thể
    toast(bySystem ? "Hết giờ — Hệ thống đã chọn ngẫu nhiên: " + card.name
                   : "Đã nhận: " + card.name)
    modal = null
    checkEvolution(card, card.targetCat)                 // v1.1 — xem bên dưới

// v1.3 — Chèn Thẻ Triệu Hồi vào rương (gọi trong rollChestCards, chỉ với Rương Gỗ)
function maybeInsertSummonCard(cards, chestType, team):
    if (chestType != "WOOD") return cards
    if (team.size() >= 4 or catsNotInTeam().isEmpty()) return cards
    p = (team.size() < 3) ? 1.0 : 0.5
    if (rng.next() < p) cards[1] = SUMMON_CARD                  // thẻ số 2 (index 1)
    return cards

// ---- Tiến hóa (v1.1) ----
function checkEvolution(card, cat):
    if (card.scope != "cat") return                     // chỉ buff riêng mới tính điểm
    cat.evoPoints = min(9, cat.evoPoints + 1)           // tối đa 9
    tier = (cat.evoPoints == 4) ? 1 : (cat.evoPoints == 9) ? 2 : 0
    if (tier == 0) return
    playEvolutionCutscene(cat, tier)                    // 1.2s, bỏ qua được
    cat.form = tier                                     // đổi ngoại hình (sprite + VFX)
    pool = EVO_SPECIALS[cat.id][tier]                   // đúng 3 lựa chọn
    openForcedChoiceModal(pool, timer = 30, onPick = (buff) => {
        cat.evoSpecials.push(buff)
        cat.activeCooldown = 0                          // nạp sẵn chiêu chủ động
    })
```

### 17.3. Quy tắc chọn mục tiêu (targeting)

- **Phạm vi (v1.8):** tướng chọn mục tiêu trong **dải tầm bắn theo chiều sâu**: `x_chuột ≤ tầm` (Hỏa/Thủy/Kim **7 ô** · Mộc **3,5 ô** · Thổ **≈2,3 ô** — mục 4.2), **không phụ thuộc y**. Không còn khóa theo làn.
- **Ưu tiên (v1.2):** chọn chuột có **khoảng cách Euclid tới tướng nhỏ nhất**; nếu bằng nhau → chuột xuất hiện trước.
- **Tia Nước (Thủy Miêu)**: dựng tia từ slot (hướng sang phải) xuyên qua mục tiêu gần nhất tới hết tầm (**7 ô — toàn sân**); trúng mọi chuột có khoảng cách tới **đoạn tia ≤ 0,5 ô**.
- **Dây leo (Mộc Miêu)**: chọn mục tiêu gần tướng nhất; AoE bán kính 1 ô quanh mục tiêu; dây leo thứ 4 bán kính 1,5 ô.
- **Đá Nổ (Thổ Miêu)**: AoE bán kính 1 ô quanh mục tiêu (mọi hướng).
- **Mưa Tên Lửa (Hỏa Miêu)**: chọn tâm vùng bán kính 2 ô có nhiều chuột nhất trong tầm (hòa → vùng gần tướng hơn).
- **Rối kim loại (Kim Miêu)**: xuất phát tại **slot** của Kim Miêu, đi **thẳng vuông góc với tường** (hướng **sang phải, +x** — v1.7) dài **7 ô** (toàn bản đồ); trúng chuột **đầu tiên** có khoảng cách tới đường tia ≤ 0,5 ô, **không đổi hướng**.
- **Địa Trấn (Thổ Miêu)**: ảnh hưởng mọi chuột trong **bán kính 3 ô quanh slot** (không cần nằm trong tầm bắn thường).
- **Băng Hà (Thủy Miêu)**: ảnh hưởng mọi chuột trong **tầm bắn (7 ô — toàn sân)** của Thủy Miêu.

### 17.4. RNG & chống save-scum

- Mỗi màn chơi có **run seed** sinh khi bắt đầu màn; mọi roll (rớt rương, rút thẻ, auto-random) đi qua **một RNG stream duy nhất** và được lưu vào save.
- Vì vậy tải lại save để "reroll" sẽ cho **kết quả y hệt** → không thể save-scum kết quả rương.
- Tỉ lệ có trọng số: hàm `pickWeighted(items, weights)`; auto-random khi hết giờ dùng **trọng số đều** (không phụ thuộc độ hiếm thẻ).

### 17.5. Dữ liệu cần lưu (save)

| Nhóm | Nội dung |
|---|---|
| Định danh | `stageId`, `difficulty`, `runSeed`, `rngState` |
| Tiến độ | `turn`, `phase`, `gamePaused`, `modal` (cards + timer + warned) |
| Tường | `hp`, `maxHp`, `shield`, danh sách hiệu ứng Thiêu Đốt đang cộng dồn |
| Đội hình | Danh sách `catId`, vị trí `slotId` (①–④ — v1.7), `activeCooldown` |
| Vị trí chuột (v1.2) | Danh sách `(x, y, targetPoint(x,y), targetY)` để khôi phục đúng đường đi chéo |
| Buff | Danh sách `(buffId, stacks)` |
| **Tiến hóa (v1.1)** | Danh sách `(catId, evoPoints, form, evoSpecialIds[], activeCooldown)` |
| **Modal đang mở** | Loại modal (`CHEST` / `SUMMON` / `EVO_SPECIAL`), danh sách thẻ/buff/tướng, `timer`, `warned`, `targetCat` |
| **Đội hình động (v1.3)** | Danh sách tướng hiện có (≤ 4, gồm cả tướng triệu hồi giữa màn), ụ đã gán |
| **Luật sân (v1.1)** | `stageRuleId` + trạng thái phụ (ví dụ `floodedLane`, `tideActive`, `bridgeBreatheLane`) |
| Rương | `chestQueue`, `woodChestsDroppedThisStage`, `chestDroppedThisTurn` |
| Thống kê | Sát thương theo hệ, số chuột đã hạ, thời gian chơi, số lần auto-random |

---

### 17.6. Data schema (JSON ví dụ)

**Tướng (cat):**

```json
{
  "id": "cat_fire",
  "name": "Lôi Hỏa Miêu",
  "breed": { "id": "american_shorthair", "name": "Mỹ lông ngắn" },   // v1.6 — giống mèo cảnh phổ biến (mục 6.1, H9)
  "element": "FIRE",
  "atk": 52,
  "attackInterval": 1.4,
  "range": 7,                                 // v1.8 — tầm theo chiều sâu sân (ô): 7 = toàn bản đồ · Mộc 3.5 · Thổ 2.3
  "form": "FIRE_ARROW",                      // hình thức tấn công (cung tên lửa)
  "targeting": "nearestInRange",              // v1.2 — mục tiêu gần nhất trong tầm
  "rangeType": "depthBand",                   // v1.8 — dải theo chiều sâu: x ≤ tầm, không phụ thuộc y (v1.2 trước là "radius")
  "defaultSlot": 2,                           // v1.7 — slot ưu tiên khi triệu hồi (② → ③ → ① → ④)
  "attack": { "id": "cung_ten_lua", "projectile": "fireArrow", "multiplier": 1.0 },
  "passive": {
    "id": "mui_ten_ruc_lua",
    "everyNthAttack": 3,
    "multiplier": 1.6,
    "burn": { "pctAtkPerSec": 0.05, "duration": 3 }
  },
  "active": {
    "id": "mua_ten_lua",
    "cooldown": 18,
    "arrows": 6, "radius": 2, "multiplier": 1.2, "appliesBurn": true
  },
  "evolution": {                             // v1.1 — tiến hóa 2 bậc
    "pointsPerPrivateBuff": 1,
    "thresholds": [4, 9],
    "specialPools": {
      "1": ["evo_hoa_1a", "evo_hoa_1b", "evo_hoa_1c"],
      "2": ["evo_hoa_2a", "evo_hoa_2b", "evo_hoa_2c"]
    },
    "forms": { "0": "sprite_cat_fire", "1": "sprite_cat_fire_evo1", "2": "sprite_cat_fire_evo2" },
    "looks": {                                  // v1.4 — trang phục nhân hóa theo bậc (mục 22.4)
      "0": "outfit_cat_fire_base", "1": "outfit_cat_fire_evo1", "2": "outfit_cat_fire_evo2",
      "faceVisible": true, "tailVisible": true
    }
  }
}
```

**Rối kim loại (đơn vị triệu hồi của Kim Miêu, v1.1):**

```json
{
  "id": "puppet_metal",
  "owner": "cat_metal",
  "element": "METAL",
  "speed": 2.5,
  "direction": "STRAIGHT_PERPENDICULAR_TO_WALL",   // v1.2/v1.7 — ngoại lệ: chỉ đi thẳng vuông góc tường, hướng sang phải (+x)
  "lineLength": 7.0,                              // v1.8 — tia rối dài 7 ô (toàn bản đồ)
  "hitRadius": 0.5,
  "lifetime": 2.8,                                // v1.8 — 7 ô ÷ 2,5 ô/s
  "maxActive": 3,
  "onContact": { "damagePctAtk": 1.0, "stunSec": 0.6, "destroyOnHit": true },
  "everyNth": { "n": 3, "id": "puppet_gold", "damagePctAtk": 1.6, "stunSec": 1.2, "splashPct": 0.5, "splashTargets": 2 }
}
```

**Kẻ địch (enemy):**

```json
{
  "id": "rat_fire",
  "name": "Chuột Xác Hỏa",
  "element": "FIRE",
  "hp": 110,
  "wallDamage": 14,
  "attackInterval": 1.0,
  "speed": 1.2,
  "traits": ["burnWall:3:3"],
  "armor": { "reduction": 0.0, "bypassedByCounter": true },
  "chestDrop": { "type": "WOOD", "chance": 0.10 }
}
```

**Tinh Anh / Boss (thêm trường `abilities` + `revive`):**

```json
{
  "id": "boss_king_rat",
  "name": "Chuột Vương Kim Giáp",
  "element": "METAL",
  "isBoss": true,
  "hp": 3200,
  "wallDamage": 40,
  "attackInterval": 1.8,
  "speed": 0.5,
  "armor": { "reduction": 0.30, "bypassedByCounter": true, "ignoreElement": "FIRE" },
  "revive": { "onceAtPct": 0.30, "blockedByCounter": true },
  "abilities": [
    { "id": "wall_shock", "everySec": 15, "wallDamage": 25, "stunOneCatSec": 2 },
    { "id": "summon", "hpPctThresholds": [0.66, 0.33], "spawn": { "id": "rat_metal", "count": 4, "spawnPoint": "WALL_CENTER" } },
    { "id": "enrage", "hpPctThreshold": 0.25, "attackSpeedPct": 0.30, "wallDamagePct": 0.20 }
  ],
  "ccImmunity": ["ROOT", "STUN"],
  "freezeResist": 0.50
}
```

**Wave (1 turn):**

```json
{
  "turn": 15,
  "isBossTurn": true,
  "encounters": [
    { "t": 0.0, "lane": "TOP",    "units": [{ "id": "rat_metal", "count": 2 }] },
    { "t": 0.0, "lane": "MIDDLE", "units": [{ "id": "rat_metal", "count": 2 }] },
    { "t": 0.0, "lane": "BOTTOM", "units": [{ "id": "rat_metal", "count": 2 }] },
    { "t": 5.0, "lane": "MIDDLE", "units": [{ "id": "boss_king_rat", "count": 1 }, { "id": "rat_fire", "count": 4 }] }
  ]
}
```

**Luật sân của màn (stageRule, v1.1):**

```json
{
  "id": "danang_dragon_bridge",
  "stageId": "stage_04_danang",
  "name": "Rồng Lửa Cầu Rồng",
  "type": "TIMED_LANE_BLAST",
  "turns": [5, 10, 15, 20],
  "effect": { "element": "FIRE", "pctMaxHpNormal": 0.20, "pctMaxHpEliteBoss": 0.05, "lane": "random_shownInIntel" }
}
```

**Buff (rương, v1.1):**

```json
{
  "id": "hoa_thieu_dot",
  "name": "Thiêu Đốt Cường Hóa",
  "scope": "cat_fire",
  "rarity": "COMMON",
  "maxStacks": 3,
  "unique": false,
  "countsTowardEvolution": true,
  "modifiers": [
    { "stat": "passive.burn.pctAtkPerSec", "op": "add", "valuePerStack": 0.03 },
    { "stat": "passive.burn.duration",     "op": "set", "value": 4, "onlyOnFirstStack": true }
  ]
}
```

**Buff đặc biệt tiến hóa (v1.1, unique, không nằm trong pool rương):**

```json
{
  "id": "evo_hoa_1b",
  "name": "Tên Nổ",
  "scope": "cat_fire",
  "tier": 1,
  "unique": true,
  "countsTowardEvolution": false,
  "modifiers": [
    { "stat": "passive.bigArrowExplosionPct", "op": "set", "value": 0.60, "radius": 1 }
  ]
}
```

**Bảng hệ số Ngũ Hành (data-driven, thay vì hard-code):**

```json
{
  "elements": ["METAL", "WOOD", "WATER", "FIRE", "EARTH"],
  "overcomes": { "METAL": "WOOD", "WOOD": "EARTH", "EARTH": "WATER", "WATER": "FIRE", "FIRE": "METAL" },
  "generates": { "METAL": "WATER", "WATER": "WOOD", "WOOD": "FIRE", "FIRE": "EARTH", "EARTH": "METAL" },
  "multipliers": {
    "overcome": 1.75, "generatedBy": 1.15, "same": 1.00, "generates": 0.85, "overcomeBy": 0.65
  }
}
```

**Thẻ Triệu Hồi Tướng (v1.3):**

```json
{
  "type": "SUMMON",
  "id": "card_summon",
  "name": "Thẻ Triệu Hồi Tướng",
  "chestTypes": ["WOOD"],
  "slotIndex": 2,
  "chance": { "teamBelow3": 1.0, "teamEquals3": 0.5, "teamEquals4": 0.0 },
  "maxTeamSize": 4,
  "countsTowardEvolution": false,
  "pickModal": { "candidates": "catsNotInTeam", "timer": 30, "autoRandomUniform": true, "defaultSlotOrder": [2, 3, 1, 4] }
}
```

### 17.7. Thời gian & hiệu năng

| Hạng mục | Quy định |
|---|---|
| Bước mô phỏng logic | Cố định **60 Hz** (dt = 1/60s); render nội suy |
| Tốc độ 1× / 2× | Nhân `dt` logic (2× = chạy 2 bước logic mỗi frame); **không** áp dụng cho đồng hồ modal rương |
| Đồng hồ modal | Dùng thời gian thực (unscaled); dừng khi app bị treo/thu nhỏ |
| Số chuột tối đa cùng lúc | ~40 (turn 20); hàng đợi spawn xử lý theo lịch |
| Kiểm tra va chạm / mục tiêu | Duyệt danh sách chuột trong khoảng cách Euclid ≤ tầm (v1.2), O(n) mỗi tướng mỗi nhịp tấn công (n nhỏ) |
| Lưu game | Tự động ở đầu mỗi Phase Chuẩn Bị và sau mỗi Phase Kết Toán; lưu thêm trạng thái modal nếu đang mở |

---

## 18. Kịch bản kiểm thử

| ID | Tình huống | Các bước | Kết quả mong đợi |
|---|---|---|---|
| TC-01 | Bảng Tình Báo đầy đủ | Vào màn mới → mở Bảng Tình Báo | Hiển thị đủ 20 turn; ô turn 9 có dấu ⚠️ Tinh Anh, ô turn 15 có dấu ⚠️ Boss; 4 thẻ hoạt động |
| TC-02 | Chọn tối đa 3 tướng | Chọn 3 thẻ tướng → bấm thẻ thứ 4 | Thẻ thứ 4 không chọn được (khóa + thông báo "Tối đa 3 tướng khởi đầu"); nút Xác nhận bật khi chọn ≥ 1 (v1.3) |
| TC-03 | Chọn 0 tướng | Không chọn thẻ nào → bấm Xác nhận | Nút Xác nhận bị khóa |
| TC-04 | Khắc chế bỏ qua giáp | Hỏa Miêu (cung tên lửa, 52 ATK) đánh Boss Kim | Sát thương = 52 × 1.0 × **1.75** = 91.0 (không bị ×0.70 của Kim Giáp) |
| TC-05 | Không khắc chế bị giáp | Thủy Miêu (tia nước, 34 ATK) đánh chuột Thổ | 34 × **0.65** (bị khắc) × **0.80** (Da Đá) = 17.68 |
| TC-06 | Tái Sinh của chuột Thủy | Bỏ mặc chuột Thủy 4 giây không bị Thổ đánh | Chuột hồi 8 HP/giây; khi bị Thổ Miêu đánh → ngừng hồi 4 giây |
| TC-07 | Xác Sống của Tinh Anh | Hạ Tinh Anh bằng đòn cuối không phải Thổ | Tinh Anh hồi sinh sau 1.5s với 450 HP |
| TC-08 | Chặn hồi sinh Tinh Anh | Hạ Tinh Anh bằng đòn Thổ là đòn cuối | Không hồi sinh; rớt Rương Bạc |
| TC-09 | Rớt rương Gỗ | Hạ nhiều chuột trong 1 turn | Tối đa **1 rương Gỗ/turn**; tổng theo ngân sách màn (M1: 6 · M2–3: 7 · M4–6: 8 · M7–9: 9 · M10: 10) |
| TC-10 | Modal rương bắt buộc | Mở rương, không thao tác | Không có nút đóng/hủy; đồng hồ bắt đầu 30s; còn 5s cảnh báo; hết 0s tự chọn ngẫu nhiên + toast |
| TC-11 | Chọn thẻ thủ công | Bấm 1 thẻ bất kỳ | Buff áp dụng ngay; tầng tăng (ví dụ 1/3 → 2/3); modal đóng; toast "Đã nhận: …" |
| TC-12 | Nhiều rương cùng turn | Rớt Rương Gỗ + Rương Bạc trong turn 9 | Mở tuần tự; rương cấp thấp trước; mỗi rương có đồng hồ 30s riêng |
| TC-13 | Tốc độ 2× và đồng hồ | Bật 2× rồi mở rương | Đồng hồ rương vẫn chạy đúng 30 giây thời gian thực |
| TC-14 | Ngẫu nhiên đều khi hết giờ | Mô phỏng 1.000 lần auto-random 3 thẻ | Tần suất mỗi thẻ ≈ 33,3% (±2%) |
| TC-15 | **Thẻ Triệu Hồi trong Rương Gỗ (v1.3)** | Đội 3 tướng, mở Rương Gỗ | 50% rương có Thẻ Triệu Hồi ở **thẻ số 2**; chọn → modal chọn 1 trong các tướng chưa có (30s); chọn xong → đội 4 tướng; các Rương Gỗ sau không còn Thẻ Triệu Hồi |
| TC-16 | **Chọn 2 tướng khởi đầu (v1.3)** | Chọn 2 tướng → vào trận | Hợp lệ (không chặn); Rương Gỗ đầu tiên **chắc chắn** có Thẻ Triệu Hồi (đội < 3) → đội 3; các rương sau 50% để lên 4 |
| TC-17 | Thua giữa turn | Để HP tường về 0 khi đang có rương trong hàng đợi | Hiện màn hình thua ngay; không mở rương |
| TC-18 | Tính sao | Thắng với HP tường 700 / 400 / 50 | 3★ / 2★ / 1★ tương ứng |
| TC-19 | Xếp lại tướng | Kéo tướng sang slot khác (①–④ — v1.7) trong Phase Chuẩn Bị (≤ 3s) | Cho phép, miễn phí; vòng tròn tầm bắn cập nhật theo slot mới |
| TC-20 | Giới hạn buff | Nhận một buff đến tầng tối đa | Buff đó không còn xuất hiện trong pool; nếu là unique thì biến mất ngay sau lần nhận đầu |
| TC-21 | **Thứ tự Phase Kết Toán (v1.3)** | Kết thúc turn có 1 rương Gỗ | Mở rương Gỗ (chọn thẻ; nếu chọn Thẻ Triệu Hồi → modal chọn tướng) → tiến hóa nếu chạm mốc → hồi 2% HP tường → tự chuyển turn kế |
| TC-22 | Lưu/tải giữa modal | Đóng app khi modal còn 12,4s → mở lại | Modal hiện lại với đúng 3 thẻ cũ và thời gian còn 12,4s |
| TC-23 | Ưu tiên mục tiêu | Nhiều chuột trong dải tầm bắn | Tướng luôn nhắm chuột có khoảng cách Euclid tới tướng nhỏ nhất (hòa → xuất hiện trước) |
| TC-24 | Boss triệu hồi | Đưa Boss xuống 66% rồi 33% HP | Mỗi mốc triệu hồi đúng 4 Chuột Xác Kim tại **giữa tường (y = 5)** |
| TC-25 | Kết thúc turn 20 | Dọn sạch chuột turn 20 | Mở rương (nếu có) → tính sao → màn hình thắng |
| **TC-26** | **5 hình thức tấn công** | Đặt mỗi tướng ở 1 **slot** (①–④), có chuột trong tầm | Hỏa: tên lửa đơn mục tiêu · Mộc: dây leo trồi + trói · Thủy: tia nước xuyên qua mục tiêu · Thổ: đá nổ AoE 1 ô · Kim: rối đi thẳng gây choáng |
| **TC-27** | **Rối kim loại** | Kim Miêu đặt ở **slot ②/③** (gần giữa tường), chuột đi qua hàng của slot | Mỗi 2.0s gọi 1 rối tại slot, đi **thẳng vuông góc với tường** (sang phải) **7 ô** (2,5 ô/s, tối đa 3); trúng chuột: 40 sát thương + choáng 0,6s rồi vỡ; rối thứ 3 là Rối Vàng (160%, choáng 1,2s, lan 50%) |
| **TC-28** | **Tầm bắn theo chiều sâu (v1.8)** | Đặt Hỏa Miêu (7 ô) và Thổ Miêu (≈2,3 ô) ở slot ②; chuột lần lượt ở x = 6,5 · x = 4 · x = 3 · x = 2 | Hỏa bắn tới **cả 4 vị trí** (toàn bản đồ); Mộc (3,5 ô) bắn tới chuột x = 3 nhưng **không** bắn chuột x = 4; Thổ chỉ bắn chuột x = 2 (≤ 2,3 ô), **không** bắn chuột x = 3; tầm **không phụ thuộc y** (cùng x, khác y → vẫn bị đánh như nhau) |
| **TC-29** | **Tiến hóa bậc 1** | Cho 1 tướng nhận buff riêng thứ 4 | Phim 1.2s + đổi sprite (hình thái 1) + modal 3 buff đặc biệt; chọn 1 → áp dụng; HUD hiện `4/9 → Tiến hóa 2` |
| **TC-30** | **Tiến hóa bậc 2** | Cho cùng tướng nhận buff riêng thứ 9 | Đổi hình thái 2 + modal 3 buff đặc biệt bậc 2; sau đó bộ đếm giữ 9/9, không tăng tiếp |
| **TC-31** | **Buff chung không tính tiến hóa** | Nhận 3 buff chung + 3 buff riêng của 1 tướng | Bộ đếm tiến hóa của tướng = **3** (buff chung không tính) |
| **TC-32** | **Hết giờ modal Buff Đặc Biệt** | Tiến hóa, không chọn trong 30s | Hệ thống chọn ngẫu nhiên đều 1/3, áp dụng buff + toast "Hết giờ — Hệ thống đã chọn ngẫu nhiên: …" |
| **TC-33** | **Thẻ Chủ Lực ưu tiên tiến hóa** | Đội có Hỏa Miêu 3/4, các tướng khác ≤ 2 điểm | Thẻ 1 của mọi rương là buff riêng Hỏa Miêu (nếu còn hợp lệ) và mang nhãn ⚡ |
| **TC-34** | **Luật sân theo màn** | Vào Màn 2 / 4 / 6 / 8 | M2: turn 5/10/15/20 chuột Thủy +25% tốc · M4: Rồng phun lửa 1 **dải ngang** (20% HP chuột thường) · M6: 1 dải ngập (chuột −25% tốc, trừ Thủy) · M8: tầm −1 ô, chuột −10% tốc |
| **TC-35** | **10 màn & mở khóa** | Thắng Màn 1 | Mở Màn 2; màn hiển thị đúng thành phố, luật sân, Tinh Anh/Boss theo mục 21 |
| **TC-36** | **Kẻ địch nặng (Trâu Thử)** | Màn 2, Trâu Thử vào tầm | HP 320, WDM 24, `Da Đá` −20%, tốc 0.55 ô/s, nhịp đánh 1.8s |
| **TC-37** | **Thời lượng màn 5–6 phút** | Chơi Màn 1 với nhịp bình thường (chọn rương ~3s) | Từ "Bắt Đầu Turn 1" đến màn kết quả: 200–260 giây; cả màn (gồm Bảng Tình Báo + chọn tướng) ≈ **5–6 phút** |
| **TC-38** | **Quy tắc mục tiêu gần nhất** | Đặt 1 chuột cách tướng 2 ô và 1 chuột cách 5 ô (cùng trong tầm) | Tướng luôn bắn chuột **gần hơn** (2 ô) trước, bất kể hướng |
| **TC-39** | **Rối đi thẳng (ngoại lệ)** | Cho chuột đi chéo lệch 1 ô so với hàng của slot Kim Miêu | Rối đi thẳng vuông góc tường (sang phải) và **không trúng** chuột lệch > 0,5 ô; chuột lệch ≤ 0,5 ô bị trúng + choáng |
| **TC-40** | **Đường đi tự do, không làn** | Theo dõi 10 chuột thường trong 1 turn | Mỗi chuột xuất hiện trong vùng của nó và đi **thẳng** tới một điểm ngẫu nhiên trên tường; không chuột nào bị giới hạn trong "làn" |
| **TC-41** | **Chọn 1 tướng khởi đầu (v1.3)** | Chọn đúng 1 tướng → vào trận | Hợp lệ; 2 Rương Gỗ đầu tiên **chắc chắn** có Thẻ Triệu Hồi (đội < 3) → đội lên 2 rồi 3; tổng không quá 4 |
| **TC-42** | **Không vượt quá 4 tướng (v1.3)** | Đội đã 4 tướng, mở thêm nhiều Rương Gỗ | Không còn Thẻ Triệu Hồi xuất hiện — rương chỉ có 3 thẻ buff |
| **TC-43** | **Thẻ Triệu Hồi không cộng tiến hóa (v1.3)** | Nhận Thẻ Triệu Hồi khi tướng A đang 3/4 điểm | Tướng A vẫn 3/4; tướng mới bắt đầu 0 điểm |
| **TC-44** | **Bỏ qua Thẻ Triệu Hồi (v1.3)** | Chọn thẻ buff thay vì Thẻ Triệu Hồi | Không triệu hồi; các Rương Gỗ sau vẫn có thể ra lại Thẻ Triệu Hồi theo tỉ lệ (100% khi đội < 3 · 50% khi đội = 3) |
| **TC-45** | **Chọn 1 trong 4 slot (v1.7)** | Lần lượt kéo 4 tướng vào slot ①–④; thử thả tướng vào slot đã có tướng | Mỗi slot chứa tối đa 1 tướng; đủ 4 tướng → cả 4 slot kín; thả vào slot có tướng → **tự hoán đổi**; vòng tròn tầm bắn + tia rối cập nhật theo slot mới |
| **TC-46** | **Hướng sân đảo (v1.7)** | Vào bất kỳ màn nào, quan sát hướng chuột | Tường thành + **4 slot xếp 1 hàng ở bên TRÁI**; chuột thường, Tinh Anh và Boss xuất hiện ở **mép/cạnh PHẢI** rồi đi **sang trái**; rối kim loại đi vuông góc tường hướng sang phải; chuột tấn công tường khi `x ≤ 0,5` |
| **TC-47** | **3 nấc tầm & trần 7 ô (v1.8)** | (a) Kéo từng tướng xem dải tầm bắn; (b) nhận `gen_tam_xa` khi đội có Thổ (2,3 ô) và Hỏa (7 ô) | (a) Hỏa/Thủy/Kim = dải **7 ô (toàn sân)** · Mộc **3,5 ô** · Thổ **≈2,3 ô**; Kim vẽ thêm tia rối 7 ô; (b) Thổ 2,3 → **2,8 ô**; Hỏa vẫn 7 ô nhưng nhận **+4% sát thương** (phần vượt trần quy đổi) |

---

## 19. Rủi ro & câu hỏi mở

### 19.1. Rủi ro thiết kế & biện pháp

| Mã | Rủi ro | Ảnh hưởng | Biện pháp giảm thiểu |
|---|---|---|---|
| R1 | Người chơi cảm thấy "bị ép bỏ 1 hệ" là không công bằng | Giảm hứng thú, tăng tỉ lệ bỏ màn | Bảng Tình Báo có cảnh báo "nếu thiếu tướng này"; nút "Đội hình gợi ý"; Rương Chiêu Mộ đến trước Tinh Anh 1 turn |
| R2 | Đồng hồ 30 giây gây khó chịu / áp lực | Người chơi bực bội khi đang suy nghĩ | Game tạm dừng phía sau modal; cảnh báo 5s; buff `util_quan_sat` +10s; có thể giảm xuống 20s ở độ khó cao (đã có) |
| R3 | Thiếu Hỏa Miêu khiến Boss gần như bất khả thi | Người chơi kẹt cứng | Theo dõi telemetry; cân nhắc giảm `Kim Giáp` từ 30% → 20% hoặc cho phép buff chung `gen_san_tinh_anh` bù |
| R4 | Tổng thời lượng 12–18 phút hơi dài cho mobile | Mệt mỏi | Lưu giữa màn, tốc độ 2×, có thể rút gọn thành 20 turn "nhanh" (180s mục tiêu < 10 phút) |
| R5 | Chơi lại bị lặp vì cùng 20 turn | Giảm tuổi thọ nội dung | RNG rương khác nhau mỗi lần; 3 mức sao; độ khó; mở rộng màn chơi theo chủ đề |
| R6 | Quá tải thông tin ở Bảng Tình Báo | Người chơi bỏ qua tình báo | Chia 4 thẻ, tóm tắt bằng biểu đồ, cảnh báo ngắn gọn 1 dòng |
| R7 | Tinh Anh/Boss trở thành "bài kiểm tra hệ" cứng nhắc | Giảm tự do build | Biến thể Sử Thi và buff chung tạo lối đi thay thế; cho phép thắng bằng sức mạnh thuần nếu đủ buff |
| **R8** | **Tiến hóa bậc 2 quá khó chạm (cần 9 buff riêng cho 1 tướng)** | Người chơi không bao giờ thấy hình thái 2 | "Thẻ Chủ Lực" ưu tiên tướng có bộ đếm cao nhất; ngân sách rương tăng dần đến 14 ở Màn 10; `gen_tien_hoa` +1 điểm; theo dõi telemetry tỉ lệ đạt bậc 2 (mục tiêu ≥ 35% ở Màn 7–10) |
| **R9** | **Dồn buff vào 1 tướng làm 2 tướng còn lại yếu** | Đội hình "một mình gánh team" | Buff đặc biệt tiến hóa thiên về khống chế/hỗ trợ (choáng, trói, hồi tường) thay vì chỉ cộng sát thương; cảnh báo khi bỏ qua 2 tướng |
| **R10** | **Khối lượng 10 màn + 9 luật sân + 9 kẻ địch mới quá lớn cho đội nhỏ** | Trễ tiến độ, chất lượng không đều | Tái dùng khung 20 turn (mục 8.1), chỉ đổi bảng thành phần theo khúc + 1 luật sân; Màn 1 là hướng dẫn; ưu tiên hoàn thiện Màn 1–3 trước |
| **R11** | **Rút gọn còn 5–6 phút có thể làm mất chiều sâu chiến thuật (20 turn quá nhanh)** | Người chơi mới không kịp đọc/đổi ụ; cảm giác hụt | Phase Chuẩn Bị tự động 3s + bấm Space; "Đội hình gợi ý"; chỉ 1 đợt/turn; giữ nguyên 20 turn để vẫn có nhịp tăng dần; ghi lại telemetry thời lượng từng turn (mục 3.4) |
| **R12** | **Bỏ làn cố định + rối Kim Miêu chỉ đi thẳng có thể khiến rối trượt nhiều** | Kim Miêu yếu đi rõ rệt | Hiển thị tia rối khi kéo tướng (mục 4.2); bán kính trúng 0,5 ô; `kim_toc_do`/`kim_hoi_gap` giúp nhiều rối hơn; buff đặc biệt `Rối Phân Thân`, `Rối Tự Nổ`, `Thiên La Kim Võng` bù lại |
| **R13** | **Chọn 1–2 tướng khởi đầu có thể quá khó cho người mới / dễ chết turn 1–4** | Người chơi mới thua sớm | Không chặn nhưng có gợi ý nhẹ + nút "Đội hình gợi ý" (mặc định 3 tướng); đội < 3 → **100%** Thẻ Triệu Hồi trong Rương Gỗ đầu tiên; telemetry theo dõi tỉ lệ thắng theo số tướng khởi đầu |
| **R14** | **Tỉ lệ 50% Thẻ Triệu Hồi khi đội = 3 có thể gây bực vì "ra thẻ triệu hồi khi đã 3 tướng"** | Người chơi cảm thấy rương bị phí | Thẻ Triệu Hồi **thay thế thẻ số 2** chứ không mất thẻ (vẫn còn 2 thẻ buff); người chơi có quyền chọn buff để bỏ qua; cân nhắc giảm còn 35–40% sau playtest |
| **R15** | **Khối lượng mỹ thuật tăng vì nhân vật nhân hóa (5 tướng × 3 bộ trang phục + 16 kẻ địch + 20 Tinh Anh/Boss, kèm animation) — v1.4** | Trễ tiến độ, chất lượng không đều, chi phí vẽ tay cao | Dùng **rig xương 2D dùng chung** (`com.unity.2d.animation` đã cài), trang phục là layer gắn vào rig; đổi bậc tiến hóa = thêm giáp/phụ kiện/hào quang thay vì vẽ lại toàn bộ; 1 atlas/hệ; ưu tiên M1–M3 trước (22.7, 21.14) |
| **R16** | **Nhân vật mặc quần áo có thể khó đọc hệ / khó phân biệt phe ở màn nhỏ (mobile) — v1.4** | Người chơi nhầm hệ, chọn sai tướng | Quy tắc H6 "đọc trong 1 giây" (22.3): màu hệ + biểu tượng ▲✿●◆■ + đạo cụ; mèo nét mực gọn – chuột xám khom rách; test đọc ở cỡ 0,75× (22.8) |
| **R17** | **Đảo hướng sân (tường TRÁI, chuột vào từ PHẢI) + giảm 6 ụ → 4 slot dễ gây nhầm với bản v1.2–v1.6 khi triển khai — v1.7** | Đội code/art vẽ sai hướng, đặt tướng sai vị trí | Đánh dấu v1.7 ở đầu tài liệu, mục 4.1–4.2, wireframe 14.3–14.4, TC-45/TC-46; đưa `wallSide = LEFT`, `spawnSide = RIGHT`, `slots = [8.75, 6.25, 3.75, 1.25]` thành **hằng số cấu hình**; rà lại toàn bộ text UI nhắc "bên trái/bên phải" |
| **R18** | **Thổ Miêu chỉ có tầm 1/3 bản đồ (≈2,3 ô) và Mộc Miêu 3,5 ô — có thể bị cảm giác "vô dụng" khi chuột chưa vào tầm, trong khi 3 tướng còn lại bắn toàn bản đồ (v1.8)** | Người chơi bỏ Thổ/Mộc, đội hình lệch về tầm xa | Bù bằng vai trò khác: Thổ có AoE 1 ô, Thành Lũy/Thạch Giáp, `Địa Trấn` (bán kính 3 ô quanh slot, **không phụ thuộc tầm**); Mộc có hồi tường 8% + `Trói`; `gen_tam_xa` cộng tầm thật cho Mộc/Thổ; theo dõi telemetry tỉ lệ chọn Thổ/Mộc; nếu cần nới Thổ lên 2,5–2,8 ô (Q22) |

### 19.2. Câu hỏi mở cần chốt trước khi triển khai

| Mã | Câu hỏi | Phương án hiện tại trong tài liệu |
|---|---|---|
| Q1 | Có cho chọn 4 tướng khởi đầu ở độ khó "Thường" không? | Không — luôn tối đa 3, thêm 1 ở Rương Chiêu Mộ |
| Q2 | **Tỉ lệ Thẻ Triệu Hồi trong Rương Gỗ nên là bao nhiêu?** | Đội < 3: **100%** · đội = 3: **50%** (mục 10.3). Có thể giảm còn 35–40% nếu playtest thấy đội lên 4 tướng quá nhanh |
| Q3 | Tinh Anh/Boss có nên hiện đầy đủ chỉ số trước trận không? | Có ở độ khó Thường (đúng tinh thần "xem thông tin kẻ địch") |
| Q4 | "Mỗi màn tối đa 4 tướng xuất hiện" hiểu là 4 tướng/màn hay 4 tướng cùng lúc trên sân? | **Tổng 4 tướng/màn** (1–3 tướng khởi đầu + tướng triệu hồi qua Thẻ Triệu Hồi; tổng ≤ 4 — v1.3) |
| Q5 | Mèo có nên có HP và bị chuột tấn công? | Không — giữ đơn giản, mọi áp lực dồn lên tường thành |
| Q6 | Có nên thêm hiệu ứng thời tiết/địa hình ảnh hưởng hệ? | Có — nhưng chỉ dưới dạng **luật sân** cố định theo màn (mục 21), không phải hệ thống thời tiết động |
| Q7 | Tốc độ 2× có làm tăng tỉ lệ rớt rương không? | Không — mọi roll độc lập với tốc độ trận đấu |
| Q8 | Người chơi có được xem lại Bảng Tình Báo giữa trận không? | Có — nút "Xem toàn bộ 20 turn" trong Phase Chuẩn Bị |
| **Q9** | **Buff đặc biệt tiến hóa có dùng đồng hồ 30 giây không?** | **Có** — dùng cùng luật 30 giây + chọn ngẫu nhiên khi hết giờ để nhất quán với rương |
| **Q10** | **Điểm tiến hóa có cộng dồn qua các màn không?** | **Không** — reset mỗi màn; ngoài màn chỉ mở khóa hình thái trong Hồ sơ Mèo (sưu tầm) |
| **Q11** | **Màn 1 và Màn 10 đều ở Hà Nội — có chấp nhận không?** | **Có** — 10 màn / 9 thành phố: Hà Nội mở đầu (hướng dẫn) và khép lại (Hoàng thành). Phương án thay thế: Màn 1 là "sân tập" phi địa danh |
| **Q12** | **Tinh Anh thứ hai ở turn 12 có áp dụng cho mọi màn không?** | Không — chỉ từ **Màn 4** trở đi (M1–M3 chỉ có Tinh Anh turn 9) |
| **Q13** | **"Mục tiêu gần nhất" hiểu là gần tướng hay gần tường?** | **Gần tướng nhất** (khoảng cách Euclid) — vì tướng đứng trên tường nên hai cách hiểu gần như trùng nhau; hòa → chuột xuất hiện trước. Nếu playtest thấy cần ưu tiên chuột sát tường hơn nữa, đổi khóa sắp xếp sang `x` nhỏ nhất |
| **Q14** | **Tốc độ 2× có nên bật mặc định ở lần chơi thứ 2 trở đi không?** | Đề xuất **có** (giúp giữ khung 5–6 phút khi chơi lại); lần đầu vẫn mặc định 1× |
| **Q15** | **5–6 phút có tính cả thời gian đọc Bảng Tình Báo không?** | **Có** (25–35 giây) theo mục 3.4; người chơi có thể bấm "Đội hình gợi ý" để nhanh hơn |
| **Q16** | **Thẻ Triệu Hồi cho người chơi chọn tướng hay triệu hồi ngẫu nhiên?** | **Cho chọn** (hiện tất cả tướng chưa có mặt, 30 giây, hết giờ ngẫu nhiên) — giữ được chiến lược "chọn hệ khắc chế"; phương án ngẫu nhiên đơn giản hơn nhưng giảm chiều sâu |
| **Q17** | **Có nên cho phép chọn 0 tướng khởi đầu (vào trận tay trắng)?** | Không — tối thiểu **1** tướng (mục 9.3); 0 tướng sẽ không thể thủ turn 1 |
| **Q18** | **Trang phục nhân vật có đổi theo thành phố/màn không? (v1.4)** | **Tướng mèo: KHÔNG** — giữ trang phục cố định theo hệ (22.4) để đọc hệ tức thì. **Chuột: CÓ** — trang phục địa phương theo màn (21.13, 7.8). Địa phương hóa còn nằm ở hậu cảnh màu nước, đạo cụ và ốp tường |
| **Q19** | **Tiến hóa có cho phép hình thái dạng thú (bốn chân) không? (v1.4)** | **Không** — cả 3 hình thái đều nhân hóa, **mặt + đuôi luôn lộ**; tiến hóa chỉ thêm giáp, phụ kiện, hào quang, vũ khí (quy tắc H3–H5, mục 22.3) |
| **Q20** | **Vì sao chọn 5 giống mèo này? Có được đổi giống khác không? (v1.6)** | Tiêu chí: (1) **phổ biến trong nhóm mèo cảnh được nuôi tại Việt Nam**, (2) **dễ nhận diện** qua tai – mõm – lông – đuôi, (3) **khớp màu/dáng của hệ** (bảng 6.1). Khi sản xuất có thể đổi giống tương đương (vd. Anh lông dài thay Ba Tư, Scotland tai cụp thay Anh lông ngắn) **miễn giữ quy tắc H9** (đặc trưng giống đọc được, giữ nguyên qua tiến hóa, không ảnh hưởng chỉ số) |
| **Q21** | **Có giữ 6 "ụ trú" cũ không? Vì sao chỉ 4 slot? (v1.7)** | **Không giữ 6 ụ** — thay bằng **4 slot xếp 1 hàng dọc trên tường thành bên trái** (① y 8,75 · ② y 6,25 · ③ y 3,75 · ④ y 1,25), **đúng bằng số tướng tối đa (4)**; người chơi **chọn 1 trong 4 slot** cho mỗi tướng. Hệ quả thiết kế: không còn slot dư → mỗi lần xếp tướng là một quyết định; muốn nới 5–6 slot ở bản mở rộng chỉ cần đổi hằng số `slots` và thêm tướng tối đa tương ứng |
| **Q22** | **Có nên nới tầm Thổ Miêu / Mộc Miêu không? (v1.8)** | Giữ đúng yêu cầu: **Thổ ≈2,3 ô (1/3 bản đồ)** · **Mộc 3,5 ô (từ giữa bản đồ)** · Hỏa/Thủy/Kim **7 ô (toàn bản đồ)** — chỉnh bằng hằng số `range` trong schema (2.3 · 3.5 · 7). Nếu playtest thấy Thổ quá yếu → nâng lên 2,5–2,8 ô hoặc cho `Đá nổ`/`Địa Trấn` mạnh hơn thay vì tăng tầm |

---

## 20. Lịch sử phiên bản

| Phiên bản | Ngày | Nội dung |
|---|---|---|
| v1.0 | 22/12/2026 | Bản thiết kế đầu tiên: cơ chế thủ thành 3 làn, Ngũ Hành tương khắc, 5 tướng mèo, 9 loại kẻ địch (7 thường + Tinh Anh + Boss), 20 turn (Tinh Anh turn 9, Boss turn 15), Bảng Tình Báo, chọn 3 tướng khởi đầu, Rương Chiêu Mộ tướng thứ 4 (cuối turn 8), hệ thống rương buff chọn 1/3 trong 30 giây, 34 buff, công thức sát thương, wireframe UI, data schema và 25 test case |
| **v1.1** | 22/12/2026 | **Bổ sung theo yêu cầu mới:** (1) 5 tướng **đứng trên tường thành** (6 ụ trú, 2 ụ/làn, tầm bắn tính từ chân tường) với **5 hình thức tấn công riêng** — Hỏa: cung tên lửa; Mộc: dây leo trói chân; Thủy: tia nước; Thổ: ném đá nổ; Kim: rối kim loại đi thẳng gây choáng; (2) **tiến hóa 2 bậc**: buff riêng thứ **4** → bậc 1, thứ **9** → bậc 2, đổi ngoại hình + chọn 1 trong 3 **buff đặc biệt** (30 buff mới), buff riêng mở rộng lên 6 buff/14 tầng, ngân sách rương 8–14/màn; (3) **10 màn chơi theo 9 thành phố lớn Việt Nam** (Màn 1 hướng dẫn tại Hà Nội – Hồ Gươm; M2 Hải Phòng, M3 Huế, M4 Đà Nẵng, M5 Nha Trang, M6 Đà Lạt, M7 Vũng Tàu, M8 TP. Hồ Chí Minh, M9 Cần Thơ; M10 Hà Nội – Hoàng thành), mỗi màn có luật sân, Tinh Anh/Boss, kẻ địch mới và bộ văn hóa riêng; test case lên 36 |
| **v1.2** | 22/12/2026 | **Bổ sung theo yêu cầu mới:** (1) **thời lượng mỗi màn rút gọn còn 5–6 phút** (mục 3.4): sân sâu 7 ô, mỗi turn 1 đợt, Chuẩn Bị ≤ 3 giây tự động, Kết Toán tự chuyển turn, mục tiêu thời lượng từng nhóm turn và bảng DPS/thời gian cập nhật (13.4); (2) **bỏ làn cố định** — sân mở 7×10 ô, chuột xuất hiện theo 3 **vùng** (Bắc/Giữa/Nam) rồi **đi thẳng** tới điểm ngẫu nhiên trên tường (mục 4.1, 8.3); (3) **tướng tự bắn theo mục tiêu gần nhất** trong **tầm bắn hình tròn** (bán kính: Hỏa 7 · Thủy 6 · Thổ 5 · Mộc 4 ô) — **riêng rối của Kim Miêu chỉ đi thẳng** vuông góc với tường (mục 4.2, 6.2); cập nhật buff, ví dụ sát thương, wireframe, schema, test case (lên 40) |
| **v1.3** | 22/12/2026 | **Bổ sung theo yêu cầu mới:** (1) **chọn 1, 2 hoặc 3 tướng khởi đầu** — không bắt buộc đủ 3 (mục 9.3, 10.2), có bảng đánh đổi 1/2/3 tướng; (2) **hủy bỏ hoàn toàn Rương Chiêu Mộ** (bỏ modal cố định cuối turn 8, bỏ `MODAL_RECRUIT`); (3) **Thẻ Triệu Hồi Tướng** xuất hiện trong **Rương Gỗ** (đội < 3: 100% · đội = 3: 50% · đội = 4: 0%) → mở modal chọn 1 trong các tướng chưa có mặt (30 giây, hết giờ ngẫu nhiên), tổng tướng vẫn ≤ 4, không cộng điểm tiến hóa; cập nhật mục 10 (viết lại), 11, 14, 17 (state machine, pseudocode, schema JSON `card_summon`), 18 (TC-15/16/21 + TC-41→44), 19 (R13–R14, Q2/Q4/Q16–Q17), 21 (Màn 1: dạy triệu hồi ở rương turn 4) |
| **v1.4** | 23/12/2026 | **Bổ sung theo yêu cầu mới (mỹ thuật – tạo hình nhân hóa):** (1) **định hướng mỹ thuật hoạt hình 2D lai Don't Starve Together × hoạt hình Ghibli** (mục 22.1–22.2, 22.8): nét mực vẽ tay gai góc + bảng màu trầm + gạch bóng chéo cho nhân vật, trên hậu cảnh màu nước ấm kiểu Ghibli; tỉ lệ pha trộn 70/30 (nhân vật) – 20/80 (bối cảnh), bảng màu hệ, nét mực 2–3 px, hiệu ứng cùng ngôn ngữ nét mực; (2) **tạo hình nhân hóa** (mục 22.3–22.5): mèo & chuột **đứng thẳng, mặc quần áo như con người, để lộ mặt và đuôi** (quy tắc H1–H7); trang phục 5 tướng mèo × 3 bậc tiến hóa (22.4; cập nhật 6.2–6.6 thêm dòng "Ngoại hình", 6.8 bảng hình thái); **bảng trang phục chuột nhân hóa** (mục mới 7.8) + ngoại hình Tinh Anh (7.4) & Boss (7.5) + cột "trang phục chuột địa phương" cho 10 màn (21.13); (3) **thông số sản xuất** (22.7: khung sprite, atlas, animation 12 fps, rig 2D), schema `looks` (17.6), 14.7 (phong cách hiệu ứng + tạo hình), 19 (R15–R16, Q18–Q19), phụ lục A.5; cập nhật bảng đầu tài liệu, mục 1, P8 (2.1), 20, README |
| **v1.5** | 23/12/2026 | **Bổ sung theo yêu cầu mới (giới tính tướng):** **Thủy Miêu** và **Mộc Miêu** là **giới tính nữ**; **Kim Miêu, Hỏa Miêu, Thổ Miêu** là **giới tính nam** (2 nữ – 3 nam). Cập nhật: bảng đầu tài liệu (v1.5), mục 1 (bullet giới tính), 6.1 (ghi chú "Giới tính đội hình"), 6.2–6.6 (thêm dòng **"Giới tính"** kèm gợi ý dáng/trang phục & xưng hô "chú/cô"), 6.8 (ghi chú giới tính giữ nguyên qua 3 hình thái — tên gọi đã khớp giới tính), 14.7 (dòng "Giới tính & xưng hô"), 22.3 (quy tắc **H8 — Giới tính rõ ràng**), 22.4 (bảng trang phục ghi rõ (nam)/(nữ) + lưu ý triển khai giới tính), Phụ lục A.6, 20, README; **không đổi chỉ số/cơ chế** |
| **v1.6** | 23/12/2026 | **Bổ sung theo yêu cầu mới (5 giống mèo phổ biến):** gán **mỗi tướng = 1 giống mèo cảnh phổ biến tại Việt Nam** — **Kim Miêu = Anh lông ngắn** (British Shorthair) · **Mộc Miêu = mèo ta/mướp Việt Nam** · **Thủy Miêu = Ba Tư** (Persian) · **Hỏa Miêu = Mỹ lông ngắn** (American Shorthair) · **Thổ Miêu = Munchkin** (chân ngắn). Cập nhật: bảng đầu tài liệu (v1.6), 1 (bullet giống mèo), 6.1 (bảng "Giống mèo của 5 tướng" + nguyên tắc), 6.2–6.6 (thêm dòng **"Giống mèo"** + cập nhật dòng "Ngoại hình"), 6.8 (bảng hình thái ghi rõ giống ở hình thái gốc), 17.6 (schema `breed`), 19.2 (Q20), 22.3 (quy tắc **H9 — Đặc trưng giống mèo**), 22.4 (bảng trang phục ghi rõ giống + lưu ý triển khai giống), Phụ lục A.7, 20, README; **không đổi chỉ số/cơ chế** |
| **v1.7** | 23/12/2026 | **Bổ sung theo yêu cầu mới (bố cục sân & 4 slot tướng):** (1) **đảo hướng chiến trường** — **tường thành ở bên TRÁI** (x = 0), **mép xuất quân ở bên PHẢI** (x = 7), chuột & Tinh Anh/Boss **di chuyển từ phải sang trái** (Tinh Anh/Boss từ giữa cạnh phải y = 5 → giữa tường); (2) **4 slot tướng xếp 1 hàng dọc trên tường bên trái**, cách đều 2,5 ô: ① y 8,75 · ② y 6,25 · ③ y 3,75 · ④ y 1,25 *(thay cho 6 "ụ trú" v1.2)*; **người chơi chọn 1 trong 4 slot cho mỗi tướng** (kéo–thả miễn phí, hoán đổi khi thả vào slot có tướng; mặc định khi triệu hồi: ② → ③ → ① → ④); (3) cập nhật toàn bộ tham chiếu: bảng đầu (v1.7), mục lục 4, 1, 3.2, **4.1–4.2 (viết lại sơ đồ + bảng)**, 6.1–6.6 (rối đi sang phải, gợi ý slot), 7.4–7.5, 8.1 & 8.3, 9.5, 10.3, 10.x FAQ, **14.3–14.4 (vẽ lại wireframe: tường trái – 4 slot – chuột từ phải)**, 14.7, 17.2/17.3/17.5/17.6 (`defaultSlot`, `defaultSlotOrder [2,3,1,4]`), **18 (TC-19/26/27/28/39 + TC-45 chọn slot + TC-46 hướng sân)**, 19 (R17, Q21), 21.1/21.2/21.5, 22.6 (bố cục khung hình), Phụ lục A/A.2/A.8, 20, README; **không đổi chỉ số/cơ chế** |
| **v1.8** | 23/12/2026 | **Bổ sung theo yêu cầu mới (tầm bắn theo chiều sâu sân):** thay **"tầm bắn hình tròn quanh slot"** (v1.2) bằng **dải tầm bắn theo chiều sâu** (`x_chuột ≤ tầm`, không phụ thuộc y) với **3 nấc**: (1) **Hỏa Miêu, Thủy Miêu, Kim Miêu = 7 ô — TOÀN BẢN ĐỒ** (Kim: tia rối dài 7 ô, 2,8 giây); (2) **Mộc Miêu = 3,5 ô — TỪ GIỮA BẢN ĐỒ**; (3) **Thổ Miêu = ≈2,3 ô — 1/3 BẢN ĐỒ (ngắn nhất)**. Cập nhật: bảng đầu (v1.8), mục lục 4, mục 1, **4.1–4.2 (bảng tầm + lý do đổi + trần tầm 7 ô)**, **6.1 (bảng tổng quan: cột tầm)**, 6.2–6.6 (dòng ATK/Nhịp/Tầm + mô tả tia/rối/Băng Hà), 6.7 (so sánh tầm), **12.3 (`thuy_tam_xa` → `thuy_tia_nhanh`)**, 12.6 (`gen_tam_xa` quy đổi phần vượt trần thành +4% sát thương), 12.10 (`evo_thuy_1c` bỏ phần +tầm), 12.12 (build Thủy), 14.3 (ghi chú hiển thị dải tầm bắn), 17.3 & 17.6 (`range`, `rangeType: "depthBand"`, `lineLength 7.0`, `lifetime 2.8`), **18 (TC-23/27/28 + TC-47)**, 19 (R18, Q22), **21.3a/21.8/21.9 (luật sân Sương Mù & Đèn Hải Đăng quy đổi theo 3 nấc)**, Phụ lục A/A.3/A.9, 20, README; **không đổi ATK/nhịp đánh/hệ số Ngũ Hành** |

---

## 21. 10 màn chơi — 9 thành phố lớn Việt Nam (v1.1)

### 21.1. Nguyên tắc thiết kế & bản đồ hành trình

- **10 màn = 9 thành phố**: Hà Nội xuất hiện **2 lần** — **Màn 1** mở đầu tại Hồ Gươm (hướng dẫn chơi) và **Màn 10** khép lại tại Hoàng thành Thăng Long (trận cuối). Tám thành phố còn lại mỗi nơi 1 màn.
- **Hành trình Bắc → Nam → về lại Thủ đô:**
  `Hà Nội (M1) → Hải Phòng (M2) → Huế (M3) → Đà Nẵng (M4) → Nha Trang (M5) → Đà Lạt (M6) → Vũng Tàu (M7) → TP. Hồ Chí Minh (M8) → Cần Thơ (M9) → Hà Nội (M10)`
- **Khung chung mọi màn** (không đổi): 20 turn · Tinh Anh ở turn 9 · Boss ở turn 15 · tối đa 4 tướng (1–3 khởi đầu + triệu hồi qua **Thẻ Triệu Hồi** trong Rương Gỗ — v1.3, **không còn Rương Chiêu Mộ**) · 1 rương/… theo ngân sách (11.2).
- **v1.2 — mọi màn dùng sân mở (mục 4.1):** chuột xuất hiện theo 3 vùng (Bắc/Giữa/Nam) rồi đi thẳng tới điểm ngẫu nhiên trên tường; tướng tự bắn **mục tiêu gần nhất** trong tầm hình tròn; **mỗi màn 5–6 phút** (mục 3.4). **v1.7 — đảo hướng & 4 slot:** tường thành ở **bên trái** với **4 slot ①–④** (người chơi chọn 1 trong 4 slot cho mỗi tướng); chuột và Tinh Anh/Boss vào từ **bên phải** (Tinh Anh/Boss: giữa cạnh phải y = 5 → giữa tường) — người chơi nên đặt tướng chủ lực ở **slot ② hoặc ③**. **v1.8 — tầm bắn theo chiều sâu sân:** **Hỏa/Thủy/Kim = 7 ô (toàn bản đồ)** · **Mộc = 3,5 ô (từ giữa bản đồ)** · **Thổ ≈2,3 ô (1/3 bản đồ)** — không phụ thuộc hàng (y).
- **Mỗi màn có 1 "hồ sơ thành phố"** gồm: **văn hóa** (hình ảnh, màu sắc, âm thanh, tên gọi bản địa), **1 luật sân** riêng, **đường đi của hệ** theo khúc, **Tinh Anh/Boss riêng**, **1 kẻ địch mới** (từ M2) và **đội hình gợi ý** (hệ nên bỏ).
- **Luật sân** hiển thị trên Bảng Tình Báo (mục 9.2) và là yếu tố người chơi phải tính **trước khi chọn 3 tướng khởi đầu**.
- **Scale tuyến tính cho lộ trình 10 màn** (thay cho công thức 13.6 khi chơi liên tục): hệ số HP `1.00 → 1.05 → 1.10 → 1.15 → 1.20 → 1.25 → 1.30 → 1.35 → 1.40 → 1.50`; WDM `1.00 → 1.00 → 1.05 → 1.05 → 1.10 → 1.10 → 1.15 → 1.15 → 1.20 → 1.25`; HP tường giữ 1000. Các con số trong mục 21 là **số cuối cùng** của màn.
- **Tinh Anh thứ hai (turn 12)**: có từ **Màn 4** trở đi, HP = **80%** Tinh Anh turn 9 của cùng màn.
- **Mở khóa**: thắng màn trước (≥ 1★) mở màn kế; sao dùng cho nâng cấp ngoài màn (16.1).

### 21.2. Màn 1 — HÀ NỘI: "Hồ Gươm Cổ Tích" ★ (HƯỚNG DẪN CHƠI)

| Hạng mục | Nội dung |
|---|---|
| **Văn hóa Hà Nội** | Hồ Hoàn Kiếm – Tháp Rùa – cầu Thê Húc – đền Ngọc Sơn; Văn Miếu – Quốc Tử Giám (bia tiến sĩ); phố cổ 36 phố phường; hoa sen; cà phê trứng; gam màu **đỏ gạch – vàng son – xanh nước hồ**; nhạc nền: đàn bầu – ca trù nhẹ, tiếng chuông đền |
| **Luật sân** | **Lời Chúc Rùa Thần** — Rùa Vàng ban phúc: toàn đội **+10% ATK** trong cả màn (hiển thị ở đầu Bảng Tình Báo) |
| **Đường đi của hệ** | Y như bảng 8.1: T1–3 Mộc · T4–8 Thổ (+Mộc, Thử Tặc) · **T9 Tinh Anh Thủy** · T10–14 Hỏa (+Thủy) · **T15 Boss Kim** (+Kim) · T16–19 Thủy (+Hỏa, Kim) · T20 hỗn hợp 5 hệ |
| **Tinh Anh T9** | **Thủy Tinh Tướng Thử** (Thủy — khắc chế bởi Thổ): HP 1500, `Xác Sống`, `Hào Quang Thủy Triều`, `Sóng Thủy Triều`, `Thân Thủy` (mục 7.4) |
| **Boss T15** | **Chuột Vương Kim Ấn Thăng Long** (Kim — khắc chế bởi Hỏa): HP 3200, `Kim Giáp`, `Xác Sống`, `Chấn Động Thành`, `Triệu Hồi`, `Cuồng Nộ`, `Uy Áp` (mục 7.5) |
| **Kẻ địch** | 7 loại chuột thường + Chuột Đục Tường lần đầu ở turn 8 |
| **Rương** | 6 Gỗ + 1 Bạc (T9) + 1 Vàng (T15) = **8** → dạy **tiến hóa bậc 1** |
| **Đội hình gợi ý** | Mộc · Thủy · Hỏa (khởi đầu) + Thổ (triệu hồi bằng **Thẻ Triệu Hồi** trong Rương Gỗ) — **bỏ Kim** |
| **Ghi chú thiết kế** | Là màn **hướng dẫn**; đồng thời là màn "giới thiệu Ngũ Hành" khi 5 hệ đều xuất hiện với số lượng dễ chịu |

**Kịch bản hướng dẫn 7 bước (Màn 1):**

| Bước | Thời điểm | Nội dung dạy | Cách thể hiện |
|---|---|---|---|
| 1 | Stage Intro | Mục tiêu: giữ tường 20 turn, Tinh Anh turn 9, Boss turn 15 | Thẻ giới thiệu + mũi tên chỉ vào mốc |
| 2 | Bảng Tình Báo | Đọc 20 turn, nhận diện hệ và **vùng xuất quân (Bắc/Giữa/Nam)** | Highlight từng ô; bắt buộc mở thẻ ④ một lần |
| 3 | Chọn tướng | Bảng khắc chế 5×5 và "Điểm khắc chế" | Thẻ tướng có nhãn ✓; nút "Đội hình gợi ý" tô sáng 3 tướng |
| 4 | Chuẩn Bị turn 1 | **Chọn 1 trong 4 slot** trên tường thành để đặt tướng, xem vùng bắn, bấm **Bắt Đầu Turn** | Kéo–thả mẫu vào slot (v1.7); 1 tướng được đặt sẵn làm ví dụ; chuột minh họa đi từ **bên phải** sang |
| 5 | Chiến Đấu turn 2 | Kích hoạt chiêu chủ động (phím 1–4) | Nhắc bấm phím 2 khi chiêu nạp sẵn |
| 6 | Kết Toán turn 4 | **Rương đầu tiên được đảm bảo rơi ở turn 4** và (nếu đội < 4) **đảm bảo có 1 Thẻ Triệu Hồi** → dạy luật chọn 1/3, đồng hồ 30 giây và triệu hồi tướng | Làm chậm đồng hồ 45 giây ở lần đầu (tutorial); sau đó về 30 giây; modal chọn tướng được minh họa |
| 7 | Turn 10–12 | **Tiến hóa bậc 1** | "Thẻ Chủ Lực" dồn vào tướng đầu tiên để chắc chắn chạm mốc 4 trước turn 12; phim tiến hóa + modal buff đặc biệt |

- **Quy tắc hướng dẫn:** chỉ bật ở lần chơi đầu tiên; có nút **"Bỏ qua hướng dẫn"**; người chơi có thể bật lại trong Cài đặt. Trong chế độ hướng dẫn, các bước 4–7 **tạm dừng trận** để chờ người chơi xác nhận.
- **Bảo đảm sư phạm:** Rương Gỗ turn 4 được **đảm bảo rơi** (không phụ thuộc RNG) và **đảm bảo chứa Thẻ Triệu Hồi** (khi đội < 4); ngưỡng 4 điểm của tướng đầu tiên được ưu tiên bởi luật Thẻ Chủ Lực → mọi người chơi đều trải nghiệm được **triệu hồi tướng** và **tiến hóa bậc 1** trong Màn 1.

### 21.3. Bảng tổng hợp 10 màn

**21.3a — Tổng quan (văn hóa, luật sân, Tinh Anh, Boss, hệ nên bỏ):**

| Màn | Thành phố | Tên màn | Luật sân | Tinh Anh T9 | Boss T15 | Hệ nên bỏ |
|---|---|---|---|---|---|---|
| 1 | Hà Nội | Hồ Gươm Cổ Tích *(hướng dẫn)* | Lời Chúc Rùa Thần: +10% ATK toàn đội | Thủy Tinh Tướng Thử (Thủy) | Chuột Vương Kim Ấn Thăng Long (Kim) | Kim |
| 2 | Hải Phòng | Thành Phố Hoa Phượng Đỏ | **Triều Cường**: turn 5/10/15/20, chuột Thủy +25% tốc | Hỏa Phượng Tướng (Hỏa) | Chuột Vương Cảng Biển (Thủy) | Hỏa |
| 3 | Huế | Cố Đô Trầm Mặc | **Nhã Nhạc Cung Đình**: turn 5/10/15/20, toàn đội +20% tốc đánh | Mộc Tướng Cấm Vệ (Mộc) | Chuột Vương Thành Quách (Thổ) | Thủy |
| 4 | Đà Nẵng | Ngũ Hành Sơn Hội Tụ | **Rồng Lửa Cầu Rồng**: turn 5/10/15/20, phun lửa 1 dải ngang | Thổ Tướng Ngũ Hành Sơn (Thổ) | Chuột Vương Hỏa Long (Hỏa) | Kim |
| 5 | Nha Trang | Xứ Trầm Hương Biển Gọi | **Yến Sào**: cuối turn 5/10/15/20, hồi 30 HP tường | Hỏa Tướng Tháp Chàm (Hỏa) | Chuột Vương Biển Ngọc (Thủy) | Kim |
| 6 | Đà Lạt | Thành Phố Ngàn Hoa Trong Sương | **Sương Mù Ngàn Hoa**: tầm −1 ô (Hỏa/Thủy/Kim 7→6 · Mộc 3,5→2,5 · Thổ 2,3→1,3); chuột −10% tốc | Thủy Tướng Sương Mù (Thủy) | Chuột Vương Ngàn Hoa (Mộc) | Thủy |
| 7 | Vũng Tàu | Hải Đăng & Nắng Biển | **Đèn Hải Đăng**: đầu turn 5/10/15/20, toàn đội +1 ô tầm (tối đa 7 ô; tướng đã toàn bản đồ +8% sát thương thay thế) | Kim Tướng Hải Đăng (Kim) | Chuột Vương Nắng Cháy (Hỏa) | Mộc |
| 8 | TP. Hồ Chí Minh | Sài Gòn Hoa Lệ | **Thành Phố Không Ngủ**: +3% rớt Gỗ, +1 rương Gỗ; HP chuột thường +10% | Thủy Tướng Bến Bạch Đằng (Thủy) | Chuột Vương Đô Thị (Kim) | Kim |
| 9 | Cần Thơ | Tây Đô Sông Nước | **Nước Lớn Miền Tây**: mỗi turn 1 dải ngập (chuột −25% tốc, trừ Thủy) | Thủy Tướng Chợ Nổi (Thủy) | Chuột Vương Lúa Vàng (Mộc) | Thủy |
| 10 | Hà Nội | Hoàng Thành Thăng Long — Hội Quân 9 Thành Phố | **Ngũ Hành Luân Chuyển** + **Cột Cờ Thiêng** (turn 10 & 15: nạp lại chiêu chủ động) | Thủy Tinh Tướng Quân (Thủy) | Chuột Vương Ngũ Hành (luân chuyển 5 hệ) | Không cố định |

**21.3b — Thông số kỹ thuật (số cuối cùng của màn):**

| Màn | Scale HP | HP Tinh Anh T9 | HP Boss T15 | Tinh Anh T12 | Kẻ địch mới | Rương (Gỗ+Bạc+Vàng) | Độ khó |
|---|---|---|---|---|---|---|---|
| 1 | ×1.00 | 1500 | 3200 | — | — | 6+1+1 = **8** | ★ |
| 2 | ×1.05 | 1575 | 3360 | — | Trâu Thử (Thổ) | 7+1+1 = **9** | ★★ |
| 3 | ×1.10 | 1650 | 3520 | — | Chuột Cấm Vệ (Mộc) | 7+1+1 = **9** | ★★ |
| 4 | ×1.15 | 1725 | 3680 | Kim | Rồng Thử (Hỏa) | 8+2+1 = **11** | ★★★ |
| 5 | ×1.20 | 1800 | 3840 | Kim | Chuột Sứa (Thủy) | 8+2+1 = **11** | ★★★ |
| 6 | ×1.25 | 1875 | 4000 | Mộc | Chuột Thông (Mộc) | 8+2+1 = **11** | ★★★ |
| 7 | ×1.30 | 1950 | 4160 | Hỏa | Chuột Còng (Thổ) | 9+2+1 = **12** | ★★★★ |
| 8 | ×1.35 | 2025 | 4320 | Kim | Chuột Xe Ôm (Kim) | 10+2+1 = **13** *(luật sân +1 Gỗ)* | ★★★★ |
| 9 | ×1.40 | 2100 | 4480 | Mộc | Chuột Ghe (Thủy) | 9+2+1 = **12** | ★★★★ |
| 10 | ×1.50 | 2250 | 6000 | Thổ (và Kim ở T18) | Chuột Vệ Sĩ Hoàng Thành (Kim) | 10+3+1 = **14** | ★★★★★ |

> Tinh Anh T12 (từ M4) có HP = **80%** HP Tinh Anh T9 cùng màn. Mỗi màn chỉ dùng **1 kẻ địch mới** (bảng đặc tính ở mục 7.7) để giữ đường cong học tập.

### 21.4. Màn 2 — HẢI PHÒNG: "Thành Phố Hoa Phượng Đỏ" ★★

| Hạng mục | Nội dung |
|---|---|
| **Văn hóa Hải Phòng** | "Thành phố hoa phượng đỏ": cảng biển – tàu thép; đảo Cát Bà – vịnh Lan Hạ; lễ hội chọi trâu Đồ Sơn; hát Đúm; bánh đa cua, bánh mì que; gam màu **đỏ phượng – xanh biển – xám thép cảng**; nhạc nền: tiếng còi tàu, hò biển |
| **Luật sân** | **Triều Cường** — vào các turn **5, 10, 15, 20**, thủy triều dâng: chuột **Thủy +25% tốc độ di chuyển**. Hiện trước trên tình báo để người chơi tính nhịp |
| **Đường đi của hệ** | T1–3 Thủy (6/8/8) · T4–8 Thủy + Hỏa (9/10/11/12/13) · **T9 Tinh Anh Hỏa** (+Hỏa×6, Thủy×4) · T10–14 Hỏa + Thổ (9/10/11/12/13) · **T15 Boss Thủy** (+Thủy×6, Hỏa×4, 6 Thủy triệu hồi) · T16–19 Hỏa + Thổ (9/10/11/12) · T20 hỗn hợp: Mộc×4, Hỏa×6, Thổ×6, Thử Tặc×2 |
| **Tinh Anh T9** | **Hỏa Phượng Tướng** (Hỏa — khắc chế bởi Thủy), HP 1575: `Xác Sống` (chặn bởi Thủy), `Lông Phượng` (mỗi 8s: 12 sát thương tường + Thiêu Đốt 3/giây trong 3s), `Rực Cháy` (HP < 50%: +25% tốc đánh) |
| **Boss T15** | **Chuột Vương Cảng Biển – Hải Triều Thử** (Thủy — khắc chế bởi Thổ), HP 3360: `Thủy Giáp` (−30% sát thương trừ Thổ), `Xác Sống` (chặn bởi Thổ), `Triều Dâng` (mỗi 15s hồi 2% HP cho mọi chuột trên sân), `Xoáy Ngầm` (mỗi 12s: 20 sát thương tường bỏ qua giảm + làm chậm 1 tướng 30%/3s), `Cuồng Nộ` (25% HP) |
| **Kẻ địch mới** | **Trâu Thử** (Thổ; HP 320; WDM 24; tốc 0.55; `Da Đá`; từ T6 — "cục chặn" nặng, chậm của đợt) |
| **Rương** | 7 Gỗ + 1 Bạc (T9) + 1 Vàng (T15) = **9** |
| **Đội hình gợi ý** | **Thổ · Thủy · Mộc · Kim** — **bỏ Hỏa** (màn không có chuột Kim; Boss hệ Thủy không cần Hỏa) |
| **Ghi chú thiết kế** | Dạy bài học "bỏ hệ nào": Hỏa Miêu mạnh nhất ở Màn 1 nhưng bị bỏ ở đây để nhường chỗ cho Kim Miêu (khắc chuột Mộc + choáng Trâu Thử) |
| **Chiến thuật** | Đặt Thổ Miêu gần giữa tường (nơi Boss Thủy đi vào) để ngắt `Tái Sinh`/`Triều Dâng`; dùng rối của Kim Miêu khóa Trâu Thử (đặt ụ sao cho tia rối cắt ngang hướng chuột đi); nhớ turn 5/10/15/20 chuột Thủy tăng tốc |

### 21.5. Màn 3 — HUẾ: "Cố Đô Trầm Mặc" ★★

| Hạng mục | Nội dung |
|---|---|
| **Văn hóa Huế** | Cố đô: Kinh thành Huế – Đại Nội – Ngọ Môn; chùa Thiên Mụ; sông Hương – cầu Tràng Tiền; nón lá, áo dài tím; nhã nhạc cung đình (UNESCO); bún bò Huế, bánh bèo, cơm hến; mưa Huế; gam màu **tím – vàng son – xanh sông Hương**; nhạc nền: nhã nhạc, chuông chùa |
| **Luật sân** | **Nhã Nhạc Cung Đình** — vào các turn **5, 10, 15, 20**, nhã nhạc vang lên: toàn đội **+20% tốc đánh** trong turn đó |
| **Đường đi của hệ** | T1–3 Thổ (6/8/8) · T4–8 Mộc + Thổ (9/10/11/12/13) · **T9 Tinh Anh Mộc** (+Mộc×6, Thổ×4) · T10–14 Thủy (9/10/11/12/13) · **T15 Boss Thổ** (+Thổ×6, Thủy×4, 6 Thổ triệu hồi) · T16–19 Kim (9/10/11/12) · T20 hỗn hợp: Mộc×6, Thủy×6, Thổ×4, Hỏa×2 |
| **Tinh Anh T9** | **Mộc Tướng Cấm Vệ – Thần Mộc Thử** (Mộc — khắc chế bởi Kim), HP 1650: `Xác Sống` (chặn bởi Kim), `Rễ Cổ Thụ` (mỗi 10s hồi 5% HP cho chuột quanh 3 ô), `Vỏ Cây` (giảm 20% sát thương Hỏa) |
| **Boss T15** | **Chuột Vương Thành Quách – Cố Đô Thử** (Thổ — khắc chế bởi Mộc), HP 3520: `Tường Thành Bất Hoại` (−30% sát thương trừ Mộc), `Xác Sống` (chặn bởi Mộc), `Địa Chấn Cố Đô` (mỗi 15s: 25 sát thương tường bỏ qua giảm + choáng 1 tướng 1.5s), `Triệu Hồi` (3 Chuột Xác Thổ ở 66% và 33%), `Cuồng Nộ` (25% HP) |
| **Kẻ địch mới** | **Chuột Cấm Vệ** (Mộc; HP 130; WDM 7; tốc 0.9; `Trống Cung Đình`: mỗi 8s làm 1 tướng ngẫu nhiên −25% tốc đánh trong 3s; từ T5) |
| **Rương** | 7 Gỗ + 1 Bạc (T9) + 1 Vàng (T15) = **9** |
| **Đội hình gợi ý** | **Mộc · Kim · Thổ · Hỏa** — **bỏ Thủy** (không có chuột Hỏa đáng kể: chỉ Hỏa×2 ở T20) |
| **Ghi chú thiết kế** | Màn đầu tiên **bắt buộc dùng Kim Miêu** (khắc Tinh Anh Mộc) → tướng "dễ bỏ" ở Màn 1 trở thành chìa khóa. Chuột Cấm Vệ dạy người chơi chọn slot/tầm bắn để canh mục tiêu hỗ trợ |
| **Chiến thuật** | `Địa Trấn` đẩy lùi cụm chuột Thủy khi tới cổng; `Đội Rối` của Kim Miêu khóa Chuột Cấm Vệ/Tinh Anh Mộc; Mộc Miêu hồi tường và `Trói` giữ chân |

### 21.6. Màn 4 — ĐÀ NẴNG: "Ngũ Hành Sơn Hội Tụ" ★★★

| Hạng mục | Nội dung |
|---|---|
| **Văn hóa Đà Nẵng** | "Thành phố đáng sống": Cầu Rồng phun lửa – Cầu Tình Yêu; Bà Nà Hills – Cầu Vàng (Bàn Tay Phật); **Ngũ Hành Sơn** (núi đá cẩm thạch mang tên Kim – Mộc – Thủy – Hỏa – Thổ Sơn); biển Mỹ Khê; bánh tráng cuốn thịt heo; pháo hoa quốc tế Đà Nẵng; gam màu **vàng cầu Rồng – xanh biển – trắng đá cẩm thạch**; nhạc nền: giai điệu trẻ trung, tiếng sóng |
| **Luật sân** | **Rồng Lửa Cầu Rồng** — đầu các turn **5, 10, 15, 20**, Rồng phun lửa thành **1 dải ngang cao 3 ô** (chọn ngẫu nhiên một trong 3 dải Bắc/Giữa/Nam, hiện trước trên tình báo): chuột thường trong dải chịu **20% HP tối đa** sát thương Hỏa; Tinh Anh/Boss chịu **5% HP tối đa** (không thể hạ Boss bằng luật sân) |
| **Đường đi của hệ** | T1–3 Hỏa (6/8/8) · T4–8 Thổ (9/10/11/12/13) · **T9 Tinh Anh Thổ** (+Thổ×6, Hỏa×4) · T10–14 Thủy + Kim (9/10/11/12/13) · **T12 Tinh Anh Kim** (+Kim×4) · **T15 Boss Hỏa** (+Hỏa×6, Thổ×4, 6 Hỏa triệu hồi) · T16–19 Thủy (9/10/11/12) · T20 hỗn hợp: Hỏa×6, Thủy×6, Thổ×4, Mộc×2 |
| **Tinh Anh T9** | **Thổ Tướng Ngũ Hành Sơn** (Thổ — khắc chế bởi Mộc), HP 1725: `Xác Sống` (Mộc), `Đá Cẩm Thạch` (giảm 30% sát thương trừ Mộc), `Núi Lở` (mỗi 12s: 18 sát thương tường) |
| **Tinh Anh T12** | **Kim Tướng Cầu Vàng** (Kim — khắc chế bởi Hỏa), HP 1380: `Giáp Kim` (−25% trừ Hỏa), `Xác Sống` (Hỏa), `Bàn Tay Phật` (mỗi 10s choáng 1 tướng 1.5s) |
| **Boss T15** | **Chuột Vương Hỏa Long – Rồng Lửa Thử** (Hỏa — khắc chế bởi Thủy), HP 3680: `Hỏa Giáp` (−30% trừ Thủy), `Xác Sống` (Thủy), `Phun Lửa` (mỗi 12s: 30 sát thương bỏ qua giảm + Thiêu Đốt 4/giây trong 4s), `Triệu Hồi` (2 Rồng Thử ở 66% và 33%), `Cuồng Nộ` (25% HP) |
| **Kẻ địch mới** | **Rồng Thử** (Hỏa; HP 140; WDM 13; tốc 1.1; `Bay Lượn`: miễn `Trói`, hiệu ứng làm chậm chỉ còn 50%; từ T5) |
| **Rương** | 8 Gỗ + 2 Bạc (T9, T12) + 1 Vàng (T15) = **11** → lần đầu đủ điều kiện **tiến hóa bậc 2** nếu dồn buff |
| **Đội hình gợi ý** | **Thủy · Mộc · Thổ · Hỏa** — **bỏ Kim** (Mộc chỉ ×2 ở T20) |
| **Ghi chú thiết kế** | Màn "đủ Ngũ Hành" (Ngũ Hành Sơn): cả 5 hệ xuất hiện; lần đầu có **Tinh Anh thứ hai (turn 12)** và rương đủ dạy **tiến hóa bậc 2** |
| **Chiến thuật** | `Băng Hà` vẫn khóa được Rồng Thử (chúng chỉ miễn `Trói`); `Đá Nổ` của Thổ Miêu quét cụm chuột Thủy; tận dụng Rồng phun lửa ở turn 5/10/15/20 để tỉa chuột thường |

### 21.7. Màn 5 — NHA TRANG: "Xứ Trầm Hương Biển Gọi" ★★★

| Hạng mục | Nội dung |
|---|---|
| **Văn hóa Nha Trang** | "Xứ trầm hương – biển gọi": vịnh Nha Trang, Hòn Tre; **tháp Bà Ponagar** (văn hóa Chăm); nghề yến sào; tắm bùn; bánh căn, chả cá, cá dầm; gam màu **xanh ngọc – đỏ gạch Chăm – vàng nắng**; nhạc nền: trống Bà (Chăm), tiếng sóng |
| **Luật sân** | **Yến Sào** — cuối các turn **5, 10, 15, 20**, đàn yến mang tổ về: hồi **30 HP** cho tường thành (không vượt HP tối đa) |
| **Đường đi của hệ** | T1–3 Hỏa (6/8/8) · T4–8 Thủy (9/10/11/12/13) · **T9 Tinh Anh Hỏa** (+Hỏa×6, Thủy×4) · T10–14 Hỏa + Kim (9/10/11/12/13) · **T12 Tinh Anh Kim** (+Kim×4) · **T15 Boss Thủy** (+Thủy×6, Hỏa×4, 6 Thủy triệu hồi) · T16–19 Thủy (9/10/11/12) · T20 hỗn hợp: Hỏa×6, Thủy×6, Kim×4, Thổ×4 (nhẹ) |
| **Tinh Anh T9** | **Hỏa Tướng Tháp Chàm** (Hỏa — khắc chế bởi Thủy), HP 1800: `Xác Sống` (Thủy), `Hỏa Vũ` (mỗi 8s: 12 sát thương tường + Thiêu Đốt 3/giây trong 3s), `Tháp Lửa` (HP < 50%: triệu hồi 2 Rồng Thử) |
| **Tinh Anh T12** | **Kim Tướng Hải Đăng** (Kim — khắc chế bởi Hỏa), HP 1440: `Giáp Kim`, `Xác Sống` (Hỏa), `Đèn Quét` (mỗi 10s choáng 1 tướng 1.2s) |
| **Boss T15** | **Chuột Vương Biển Ngọc – Hải Vương Thử** (Thủy — khắc chế bởi Thổ), HP 3840: `Thủy Giáp` (−30% trừ Thổ), `Xác Sống` (Thổ), `Triều Cuốn` (mỗi 12s: 20 sát thương tường + làm chậm 2 tướng 25%/3s), `Triệu Hồi` (3 Chuột Biển ở 66% và 33%), `Cuồng Nộ` (25% HP) |
| **Kẻ địch mới** | **Chuột Sứa** (Thủy; HP 90; WDM 8; tốc 1.0; `Châm`: khi chết làm 1 tướng ngẫu nhiên −20% tốc đánh trong 3s; `Tái Sinh`) |
| **Rương** | 8 Gỗ + 2 Bạc (T9, T12) + 1 Vàng (T15) = **11** |
| **Đội hình gợi ý** | **Thủy · Thổ · Hỏa · Mộc** — **bỏ Kim** (chỉ có Thổ×4 nhẹ ở T20) |
| **Ghi chú thiết kế** | Màn "biển" thuần: chuột Thủy chiếm ưu thế → Thổ Miêu bắt buộc; Tinh Anh Hỏa + Boss Thủy tạo thế "hai đầu" buộc phải cân bằng hai hướng |
| **Chiến thuật** | Thổ Miêu đặt gần giữa tường canh Boss Thủy; Thủy Miêu + Hỏa Miêu dọn Rồng Thử/Chuột Sứa; tận dụng `Yến Sào` để giữ tường khi bị áp sát |

### 21.8. Màn 6 — ĐÀ LẠT: "Thành Phố Ngàn Hoa Trong Sương" ★★★

| Hạng mục | Nội dung |
|---|---|
| **Văn hóa Đà Lạt** | "Thành phố ngàn hoa trong sương": hồ Xuân Hương; ga Đà Lạt – xe lửa cổ; nhà thờ Con Gà; chợ đêm; vườn dâu; đồi chè Cầu Đất; rừng thông; kiến trúc Pháp; gam màu **trắng sương – hồng hoa – xanh thông**; nhạc nền: tiếng thông reo, nhạc nhẹ |
| **Luật sân** | **Sương Mù Ngàn Hoa** — sương mờ: **tầm bắn của tất cả tướng −1 ô** (tối thiểu 1): Hỏa/Thủy/Kim 7→6 · Mộc 3,5→2,5 · Thổ 2,3→1,3; đổi lại chuột bị **−10% tốc độ** (đường trơn). Hiển thị hệ số trên HUD |
| **Đường đi của hệ** | T1–3 Mộc (6/8/8) · T4–8 Thủy (9/10/11/12/13) · **T9 Tinh Anh Thủy** (+Thủy×6, Mộc×4) · T10–14 Mộc + Thổ (9/10/11/12/13) · **T12 Tinh Anh Mộc** (+Mộc×4) · **T15 Boss Mộc** (+Mộc×6, Thủy×4, 6 Mộc triệu hồi) · T16–19 Thổ (9/10/11/12) · T20 hỗn hợp: Mộc×6, Thủy×4, Thổ×4, Kim×4 (nhẹ) |
| **Tinh Anh T9** | **Thủy Tướng Sương Mù** (Thủy — khắc chế bởi Thổ), HP 1875: `Xác Sống` (Thổ), `Sương Giá` (mỗi 10s: làm chậm 1 tướng 30%/3s + 14 sát thương tường), `Tái Sinh` |
| **Tinh Anh T12** | **Mộc Tướng Đồi Thông** (Mộc — khắc chế bởi Kim), HP 1500: `Xác Sống` (Kim), `Vỏ Thông` (miễn `Thiêu Đốt`), `Rễ Thông` (mỗi 10s hồi 4% HP cho chuột quanh 3 ô) |
| **Boss T15** | **Chuột Vương Ngàn Hoa – Thông Lâm Thử** (Mộc — khắc chế bởi Kim), HP 4000: `Vỏ Thông` (−30% sát thương trừ Kim, miễn `Thiêu Đốt`), `Xác Sống` (Kim), `Hoa Độc` (mỗi 15s: 20 sát thương tường + làm chậm mọi tướng 30% trong 2s), `Triệu Hồi` (3 Chuột Thông ở 66% và 33%), `Cuồng Nộ` (25% HP) |
| **Kẻ địch mới** | **Chuột Thông** (Mộc; HP 260; WDM 14; tốc 0.7; `Vỏ Thông`: giảm 15% sát thương Hỏa, miễn `Thiêu Đốt`; từ T5) |
| **Rương** | 8 Gỗ + 2 Bạc (T9, T12) + 1 Vàng (T15) = **11** |
| **Đội hình gợi ý** | **Kim · Thổ · Mộc · Hỏa** — **bỏ Thủy** (không có chuột Hỏa; Hỏa Miêu chỉ dùng cho Kim×4 ở T20) |
| **Ghi chú thiết kế** | Luật sân "Sương Mù" làm tướng tầm xa mất lợi thế → khuyến khích buff `gen_tam_xa` (kéo 3 tướng toàn bản đồ trở lại 7 ô, hoặc cộng tầm thật cho Mộc/Thổ); Chuột Thông kháng Hỏa dạy "không phải lúc nào Hỏa cũng là vua" |
| **Chiến thuật** | Kim Miêu khắc chuột Mộc/Chuột Thông; Thổ Miêu canh vùng xuất quân Thủy; nhớ tầm −1 ô → Hỏa/Thủy/Kim còn **6 ô** · Mộc **2,5 ô** · Thổ **1,3 ô** |

### 21.9. Màn 7 — VŨNG TÀU: "Hải Đăng & Nắng Biển" ★★★★

| Hạng mục | Nội dung |
|---|---|
| **Văn hóa Vũng Tàu** | "Thành phố biển": tượng Chúa Kitô Vua trên núi Nhỏ; hải đăng Vũng Tàu; Bạch Dinh; bãi Sau – bãi Trước; bánh khọt, nước mắm; hoa sứ; suối nước nóng Bình Châu; gam màu **xanh biển – trắng hải đăng – vàng nắng**; nhạc nền: tiếng hải âu, nhạc biển |
| **Luật sân** | **Đèn Hải Đăng** — đầu các turn **5, 10, 15, 20**, đèn quét sáng: toàn đội **+1 ô tầm bắn** (tối đa 7 ô) trong turn đó; tướng đã ở tầm tối đa (Hỏa/Thủy/Kim) nhận **+8% sát thương** thay thế |
| **Đường đi của hệ** | T1–3 Hỏa (6/8/8) · T4–8 Thủy (9/10/11/12/13) · **T9 Tinh Anh Kim** (+Kim×6, Hỏa×4) · T10–14 Hỏa + Thổ (9/10/11/12/13) · **T12 Tinh Anh Hỏa** (+Hỏa×4) · **T15 Boss Hỏa** (+Hỏa×6, Kim×4, 6 Hỏa triệu hồi) · T16–19 Thổ (9/10/11/12) · T20 hỗn hợp: Hỏa×6, Thổ×6, Thủy×4, Mộc×2 |
| **Tinh Anh T9** | **Kim Tướng Hải Đăng** (Kim — khắc chế bởi Hỏa), HP 1950: `Giáp Kim` (−25% trừ Hỏa), `Xác Sống` (Hỏa), `Tia Sáng` (mỗi 10s choáng 1 tướng 1.2s) |
| **Tinh Anh T12** | **Hỏa Tướng Mặt Trời** (Hỏa — khắc chế bởi Thủy), HP 1560: `Xác Sống` (Thủy), `Nắng Gắt` (chuột quanh 3 ô +20% tốc), `Hỏa Vũ` (mỗi 8s: 12 sát thương tường + Thiêu Đốt 3/giây trong 3s) |
| **Boss T15** | **Chuột Vương Nắng Cháy – Hỏa Diệm Thử** (Hỏa — khắc chế bởi Thủy), HP 4160: `Hỏa Giáp` (−30% trừ Thủy), `Xác Sống` (Thủy), `Nắng Thiêu` (mỗi 12s: 30 sát thương bỏ qua giảm + Thiêu Đốt 4/giây trong 4s), `Triệu Hồi` (3 Chuột Nắng ở 66% và 33%), `Cuồng Nộ` (25% HP) |
| **Kẻ địch mới** | **Chuột Còng** (Thổ; HP 300; WDM 18; tốc 0.6; `Giáp Cua`: giảm 30% sát thương trừ hệ khắc chế (Mộc); từ T4) |
| **Rương** | 9 Gỗ + 2 Bạc (T9, T12) + 1 Vàng (T15) = **12** |
| **Đội hình gợi ý** | **Thủy · Thổ · Hỏa · Kim** — **bỏ Mộc** (⚠️ màn rủi ro cao: Chuột Còng hệ Thổ không bị khắc chế và mất nguồn hồi tường → bù bằng buff tường + Thổ Miêu) |
| **Ghi chú thiết kế** | Màn duy nhất khuyến nghị **bỏ Mộc Miêu** → dạy người chơi biết chấp nhận rủi ro; Chuột Còng là "trùm phụ" không bị khắc chế ở màn này |
| **Chiến thuật** | Dồn buff tường (`wall_gach_da`, `tho_thach_giap`, `wall_gia_co`) để bù việc mất Mộc Miêu; Thổ Miêu + Hỏa Miêu xử lý Chuột Còng bằng sát thương thuần; tận dụng `Đèn Hải Đăng` ở turn 5/10/15/20 |

### 21.10. Màn 8 — TP. HỒ CHÍ MINH: "Sài Gòn Hoa Lệ" ★★★★

| Hạng mục | Nội dung |
|---|---|
| **Văn hóa TP. Hồ Chí Minh** | "Sài Gòn hoa lệ – Hòn ngọc Viễn Đông": Chợ Bến Thành (đồng hồ); Dinh Độc Lập; Nhà thờ Đức Bà; Bưu điện Trung tâm; phố đi bộ Nguyễn Huệ; Bến Bạch Đằng; cà phê sữa đá, bánh mì Sài Gòn; thành phố không ngủ; gam màu **neon vàng – đỏ – xanh đô thị**; nhạc nền: cải lương – bolero phối hiện đại |
| **Luật sân** | **Thành Phố Không Ngủ** — Sài Gòn năng động: **+3% tỉ lệ rớt Rương Gỗ** và **+1 rương Gỗ tối đa** (10 Gỗ), đổi lại **HP chuột thường +10%** |
| **Đường đi của hệ** | T1–3 Thủy (6/8/8) · T4–8 Thổ (9/10/11/12/13) · **T9 Tinh Anh Thủy** (+Thủy×6, Hỏa×4) · T10–14 Hỏa + Kim nhẹ (9/10/11/12/13) · **T12 Tinh Anh Kim** (+Kim×4) · **T15 Boss Kim** (+Kim×6, Thủy×4, 6 Kim triệu hồi) · T16–19 Hỏa + Thổ (9/10/11/12) · T20 hỗn hợp: Thủy×6, Hỏa×6, Thổ×4, Mộc×2 (nhẹ) |
| **Tinh Anh T9** | **Thủy Tướng Bến Bạch Đằng** (Thủy — khắc chế bởi Thổ), HP 2025: `Xác Sống` (Thổ), `Sóng Bến` (mỗi 10s: 16 sát thương tường + làm chậm 1 tướng 30%/3s), `Tái Sinh` |
| **Tinh Anh T12** | **Kim Tướng Chợ Bến Thành** (Kim — khắc chế bởi Hỏa), HP 1620: `Giáp Kim` (−25% trừ Hỏa), `Xác Sống` (Hỏa), `Chuông Báo Giờ` (mỗi 10s hồi 6% HP cho chuột quanh 3 ô) |
| **Boss T15** | **Chuột Vương Đô Thị – Kim Giáp Tân Thời** (Kim — khắc chế bởi Hỏa), HP 4320: `Kim Giáp` (−30% trừ Hỏa), `Xác Sống` (Hỏa), `Kèn Xe Hỗn Loạn` (mỗi 15s làm chậm 2 tướng ngẫu nhiên 25% tốc đánh/3s), `Triệu Hồi` (4 Chuột Xác Kim ở 66% và 33%), `Cuồng Nộ` (25% HP) |
| **Kẻ địch mới** | **Chuột Xe Ôm** (Kim; HP 80; WDM 7; tốc 1.8; `Lạng Lách`: miễn `Trói`, làm chậm chỉ còn 50%; từ T5) |
| **Rương** | 10 Gỗ (9 chuẩn + 1 từ luật sân) + 2 Bạc (T9, T12) + 1 Vàng (T15) = **13** |
| **Đội hình gợi ý** | **Thổ · Mộc · Thủy · Hỏa** — **bỏ Kim** (Mộc chỉ ×2 ở T20) |
| **Ghi chú thiết kế** | Màn "thưởng – phạt": nhiều rương hơn (dễ tiến hóa bậc 2) nhưng chuột khỏe hơn 10% và Chuột Xe Ôm rất nhanh → Thổ Miêu là chìa khóa giữ cổng |
| **Chiến thuật** | Thả `Địa Trấn` khi Chuột Xe Ôm áp sát; `Tia Nước` của Thủy Miêu quét cụm chuột Hỏa trên cùng đường tia; giữ Hỏa Miêu khỏe cho Tinh Anh Kim (T12) và Boss Kim (T15) |

### 21.11. Màn 9 — CẦN THƠ: "Tây Đô Sông Nước" ★★★★

| Hạng mục | Nội dung |
|---|---|
| **Văn hóa Cần Thơ** | "Tây Đô sông nước": bến Ninh Kiều; chợ nổi Cái Răng (ghe xuồng bán trái cây, hủ tiếu); đờn ca tài tử Nam Bộ (UNESCO); vườn trái cây, ruộng lúa; gạo trắng nước trong; bánh cống, cá lóc nướng trui; cầu Cần Thơ; gam màu **xanh lúa – vàng trái cây – nâu ghe gỗ**; nhạc nền: đờn ca tài tử, tiếng ghe |
| **Luật sân** | **Nước Lớn Miền Tây** — mỗi turn có **1 dải ngập** (chọn ngẫu nhiên Bắc/Giữa/Nam, hiện trước trên tình báo): chuột trong dải ngập bị **−25% tốc độ**; **chuột Thủy miễn nhiễm** |
| **Đường đi của hệ** | T1–3 Thủy (6/8/8) · T4–8 Mộc (9/10/11/12/13) · **T9 Tinh Anh Thủy** (+Thủy×6, Mộc×4) · T10–14 Mộc + Thủy (9/10/11/12/13) · **T12 Tinh Anh Mộc** (+Mộc×4) · **T15 Boss Mộc** (+Mộc×6, Thủy×4, 6 Mộc triệu hồi) · T16–19 Thổ (9/10/11/12) · T20 hỗn hợp: Thủy×6, Mộc×6, Thổ×4, Kim×2 (nhẹ) |
| **Tinh Anh T9** | **Thủy Tướng Chợ Nổi** (Thủy — khắc chế bởi Thổ), HP 2100: `Xác Sống` (Thổ), `Nước Xiết` (mỗi 10s: 16 sát thương tường + làm chậm 1 tướng 30%/3s), `Tái Sinh` |
| **Tinh Anh T12** | **Mộc Tướng Vườn Xanh** (Mộc — khắc chế bởi Kim), HP 1680: `Xác Sống` (Kim), `Vỏ Dừa` (giảm 20% sát thương Hỏa), `Rễ Vườn` (mỗi 10s hồi 4% HP cho chuột quanh 3 ô) |
| **Boss T15** | **Chuột Vương Lúa Vàng – Tây Đô Thử** (Mộc — khắc chế bởi Kim), HP 4480: `Vỏ Trấu` (−30% trừ Kim), `Xác Sống` (Kim), `Mùa Vụ` (mỗi 15s hồi 3% HP cho mọi chuột trên sân), `Triệu Hồi` (3 Chuột Ghe ở 66% và 33%), `Cuồng Nộ` (25% HP) |
| **Kẻ địch mới** | **Chuột Ghe** (Thủy; HP 200; WDM 10; tốc 0.9; `Chở Quân`: khi chết nhả ra 2 Thử Tặc; `Tái Sinh`; từ T6) |
| **Rương** | 9 Gỗ + 2 Bạc (T9, T12) + 1 Vàng (T15) = **12** |
| **Đội hình gợi ý** | **Thổ · Kim · Mộc · Hỏa** — **bỏ Thủy** (không có chuột Hỏa; Hỏa Miêu chỉ dùng cho Kim×2 ở T20) |
| **Ghi chú thiết kế** | Màn "tổng duyệt" trước trận cuối: hai hệ Thủy + Mộc chiếm ưu thế, Boss hồi HP theo thời gian (`Mùa Vụ`) → ưu tiên sát thương đơn mục tiêu (Rối Vàng của Kim Miêu + Cung Tên Lửa) |
| **Chiến thuật** | `Trói` của Mộc Miêu + `Địa Trấn` của Thổ Miêu giữ chuột Thủy tại cổng; Chuột Ghe khi chết nhả 2 Thử Tặc → để `Đá Nổ`/rối của Kim Miêu dọn nhanh |

### 21.12. Màn 10 — HÀ NỘI (CUỐI): "Hoàng Thành Thăng Long — Hội Quân 9 Thành Phố" ★★★★★

| Hạng mục | Nội dung |
|---|---|
| **Văn hóa Hà Nội (khép màn)** | Hoàng thành Thăng Long (UNESCO) – Cột cờ Hà Nội – Điện Kính Thiên – rồng thời Lý; gốm Bát Tràng, lụa Hà Đông, sen Hồ Tây; **hội quân 9 thành phố**: mỗi khúc màn tái hiện một cụm di sản của 1 thành phố (Hà Nội – Hải Phòng – Huế – Đà Nẵng – Nha Trang – Đà Lạt – Vũng Tàu – TP.HCM – Cần Thơ); gam màu **đỏ gạch – vàng son – xanh Hồ Gươm**; nhạc nền hào hùng, phối âm sắc 9 vùng miền |
| **Luật sân** | (1) **Ngũ Hành Luân Chuyển** — Boss "Chuột Vương Ngũ Hành" **đổi hệ** mỗi khi mất 20% HP: Kim → Thủy → Hỏa → Thổ → Mộc (lặp vòng); mỗi giai đoạn Boss có `Giáp` giảm 30% sát thương trừ **hệ khắc chế của hệ hiện tại**; (2) **Cột Cờ Thiêng** — đầu turn **10** và **15**: nạp lại toàn bộ chiêu chủ động của tướng |
| **Đường đi của hệ** | T1–2 Mộc (Hà Nội – sen Hồ Tây) · T3–4 Thủy (Hải Phòng) · T5–6 Thổ (Huế) · T7–8 Hỏa (Đà Nẵng) · **T9 Tinh Anh Thủy** (TP.HCM) · T10–11 Kim · **T12 Tinh Anh Thổ** (Cần Thơ) · T13–14 Mộc + Thủy (Nha Trang) · **T15 BOSS Ngũ Hành** · T16–17 Thủy + Thổ (Đà Lạt) · **T18 Tinh Anh Kim** (Vũng Tàu) · T19 Hỏa + Thổ · T20 đại quân 5 hệ |
| **Tinh Anh T9** | **Thủy Tinh Tướng Quân** (Thủy — khắc chế bởi Thổ), HP 2250: `Xác Sống` (Thổ), `Hào Quang Thủy Triều` (+15% tốc chuột quanh 3 ô), `Sóng Thủy Triều`, `Thân Thủy` |
| **Tinh Anh T12** | **Thổ Tướng Hoàng Thành** (Thổ — khắc chế bởi Mộc), HP 1800: `Xác Sống` (Mộc), `Đá Cẩm Thạch` (−30% trừ Mộc), `Chấn Động` (mỗi 12s: 20 sát thương tường + choáng 1 tướng 1.2s) |
| **Tinh Anh T18** | **Kim Tướng Vệ Sĩ** (Kim — khắc chế bởi Hỏa), HP 1800: `Giáp Kim` (−25% trừ Hỏa), `Xác Sống` (Hỏa), `Khiên Thép` (nếu Boss còn sống: hồi 10% HP Boss dưới dạng lá chắn) |
| **Boss T15** | **Chuột Vương Ngũ Hành** — HP **6000**, hệ luân chuyển. `Giáp Ngũ Hành` (−30% sát thương trừ hệ khắc chế của hệ hiện tại), `Chuyển Hệ` (đổi hệ mỗi 20% HP kèm hào quang theo hệ), `Xác Sống` (hồi sinh 30% — chỉ bị chặn nếu đòn kết liễu là hệ khắc chế **của hệ hiện tại lúc chết**), `Triệu Hồi` (3 chuột cùng hệ hiện tại ở 66% và 33%), `Cuồng Nộ` (25% HP) |
| **Kẻ địch mới** | **Chuột Vệ Sĩ Hoàng Thành** (Kim; HP 220; WDM 15; tốc 0.8; `Giáp Kim`; chỉ xuất hiện trong đợt triệu hồi của Boss) |
| **Rương** | 10 Gỗ + 3 Bạc (T9, T12, T18) + 1 Vàng (T15) = **14** |
| **Đội hình gợi ý** | Bất kỳ 4 tướng phủ được nhiều hệ nhất — gợi ý **Mộc · Thủy · Hỏa · Thổ** (đội hình A của Màn 1). Mỗi đội 4 tướng sẽ có **đúng 1 giai đoạn** Boss không bị khắc chế → phải vượt qua bằng buff đặc biệt/khống chế |
| **Ghi chú thiết kế** | Trận cuối: Boss 5 giai đoạn buộc cả 4 tướng thay phiên gánh sát thương; Cột Cờ Thiêng tạo nhịp "hồi chiêu kép" ở turn 10 & 15; 3 Tinh Anh trấn các mốc 9 – 12 – 18 để ngăn người chơi dồn hết vào Boss |
| **Chiến thuật** | Giữ `Địa Trấn`/`Băng Hà` cho giai đoạn Thủy – Hỏa của Boss; dồn `Mưa Tên Lửa` khi Boss mang hệ Kim; ở giai đoạn hệ Mộc (nếu bỏ Kim Miêu) hãy dùng sát thương thuần + buff khắc chế |

### 21.13. Bộ nhận diện văn hóa (art – audio) cho 10 màn

| Màn | Bảng màu chủ đạo | Âm thanh / nhạc cụ | Chi tiết trang trí trên tường thành | Trang phục chuột địa phương (nhân hóa, v1.4) |
|---|---|---|---|---|
| M1 Hà Nội | đỏ gạch – vàng son – xanh hồ | đàn bầu, chuông đền | Tháp Rùa, cầu Thê Húc | áo the rách, khăn quàng phố cổ, guốc mộc gãy |
| M2 Hải Phòng | đỏ phượng – xanh biển – xám thép | còi tàu, hò biển | hoa phượng, mỏ neo, container | áo thủy thủ sọc rách, mũ sắt hở mặt kiểu công nhân cảng |
| M3 Huế | tím – vàng son – xanh sông Hương | nhã nhạc, chuông chùa | Ngọ Môn, nón lá, hoa sen | áo dài ngũ thân rách, khăn đóng lệch, dép lốp |
| M4 Đà Nẵng | vàng cầu Rồng – xanh biển – trắng đá | sóng biển, pháo hoa | đầu rồng, Cầu Vàng, 5 núi Ngũ Hành | áo vải thô miền biển rách vai, mũ vải cùn, dải vải đỏ – vàng |
| M5 Nha Trang | xanh ngọc – đỏ gạch Chăm – vàng nắng | trống Bà, sóng biển | tháp Chăm, tổ yến, san hô | áo bà ba mỏng rách, khăn rằn, vỏ sò/san hô cài tai |
| M6 Đà Lạt | trắng sương – hồng hoa – xanh thông | tiếng thông reo, nhạc nhẹ | rừng thông, hoa, đầu máy xe lửa cổ | áo len rách, mũ len lệch hở tai, áo choàng dạ |
| M7 Vũng Tàu | xanh biển – trắng hải đăng – vàng nắng | hải âu, nhạc biển | hải đăng, hoa sứ | áo ngư phủ rách, nón lá mòn, chân đất |
| M8 TP.HCM | neon vàng – đỏ – xanh đô thị | cải lương – bolero phối hiện đại | đồng hồ Bến Thành, đèn neon, bánh mì | áo khoác bomber rách, mũ bảo hiểm hở mặt, quần jeans xé gối |
| M9 Cần Thơ | xanh lúa – vàng trái cây – nâu ghe | đờn ca tài tử, tiếng ghe | ghe chợ nổi, lúa, cầu Cần Thơ | áo bà ba rách, khăn rằn buộc đầu, áo tơi lá |
| M10 Hà Nội | đỏ gạch – vàng son – xanh Hồ Gươm | hào hùng, phối 9 vùng miền | Cột cờ, rồng thời Lý, 9 biểu tượng thành phố | áo lính cấm quân rách, giáp đồng vá víu, khăn đỏ hoàng thành |

> **v1.4:** cột cuối là **địa phương hóa trang phục chuột** theo màn (mục 22.6). Trang phục **tướng mèo giữ cố định theo hệ** (22.4) để nhận diện tức thì; bối cảnh & đạo cụ mỗi màn vẽ màu nước Ghibli theo bảng màu ở trên.

### 21.14. Ghi chú cân bằng cho chiến dịch 10 màn

- **Thời lượng:** 10 màn × 12–18 phút ≈ **2,5–3 giờ** cho lần chơi đầu; chơi lại nhanh hơn nhờ đã biết tướng và luật sân.
- **Đường cong tiến hóa:** M1–M3 chạm **bậc 1** là mục tiêu; **bậc 2** bắt đầu khả thi từ **M4** (11 rương) và thoải mái từ **M7–M10** (12–14 rương).
- **Phân bổ "hệ nên bỏ" trong 10 màn gợi ý:** bỏ **Kim** 4 màn (M1, M4, M5, M8) · bỏ **Thủy** 3 màn (M3, M6, M9) · bỏ **Hỏa** 1 màn (M2) · bỏ **Mộc** 1 màn (M7) · M10 không cố định. Chưa màn nào khuyến nghị bỏ **Thổ** (Thổ Miêu vừa hộ thành vừa khắc Thủy) → cân nhắc thêm màn "bỏ Thổ" ở bản mở rộng.
- **Độ khó tăng dần:** nhờ kết hợp scale tuyến tính (21.1) + luật sân + 1 kẻ địch mới/màn + Tinh Anh thứ hai từ M4.
- **Kiểm soát phạm vi:** nếu đội sản xuất mỏng, làm theo thứ tự **M1 (hướng dẫn) → M2 → M3 → M4 → …**; có thể phát hành đợt 1 với 5 màn (Hà Nội, Hải Phòng, Huế, Đà Nẵng, Nha Trang) và các màn còn lại ở đợt sau.


---

## 22. Định hướng mỹ thuật & tạo hình nhân hóa (v1.4)

> **Tóm tắt:** Toàn bộ game vẽ theo phong cách **hoạt hình 2D thủ công (hand-drawn cartoon)**: *nhân vật & đạo cụ* mang nét mực gai góc, trầm, dị biệt của **Don't Starve Together**; *khung cảnh* mang màu nước ấm, trong trẻo, giàu chất thơ của **hoạt hình Ghibli**. Mèo giữ thành và chuột zombie đều **được nhân hóa**: đứng thẳng bằng hai chân, **mặc quần áo như con người, để lộ mặt và đuôi**.

### 22.1. Công thức pha trộn hai phong cách

| Thành phần | Lấy từ **Don't Starve Together** | Lấy từ **hoạt hình Ghibli** | Kết quả trong game |
|---|---|---|---|
| Nét vẽ | Viền mực nâu đen đậm, **rung tay**, chồng nét, **gạch bóng chéo** (cross-hatch) | — | Nhân vật, vũ khí, đạo cụ, cây cối tiền cảnh |
| Màu | Bảng màu **trầm, bạc màu**, đất; tương phản giá trị cao | Màu nước trong, ấm; nắng vàng dịu; xanh lá non, xanh trời ngọc | Nhân vật "trầm & bẩn" ở tiền cảnh — nền sáng & mơ phía sau |
| Dáng | Phóng đại, chi tiết lệch, tay chân mảnh khẳng khiu, mắt to biểu cảm | Mềm mại, tròn trịa đáng yêu, chuyển động nhẹ nhàng | **Mèo:** dáng người gọn, tay chân mảnh, mắt to. **Chuột:** khom, lệch, gầy |
| Chuyển động | Nhịp nhún, giật cục **12 fps** kiểu stop-motion | Nhịp mềm, giữ nhịp 2–3 frame (follow-through) | Nhân vật 12 fps; gió, mây, cỏ, lá, diều bay 8–12 fps rất mềm |
| Bối cảnh | Chi tiết rác, cỏ khô, tường nứt kiểu gothic | Đồng quê, phố cổ, sông nước, trời mây, nắng xiên (chất *Hàng xóm của tôi là Totoro*, *Thành phố với biển*) | Hậu cảnh 9 thành phố VN (21.13) vẽ như **tranh màu nước** |
| Ánh sáng | Bóng đổ mảng cứng + viền sáng nhẹ | Ngược sáng ấm, mây trôi, cột sáng qua tán cây | Bóng mảng cứng cho nhân vật — ánh ấm cho bầu trời |

**Tỉ lệ pha trộn:** *Nhân vật & vật thể tương tác = 70% Don't Starve / 30% Ghibli*; *bối cảnh & bầu trời = 20% Don't Starve (chỉ ở nứt, rêu, rác) / 80% Ghibli*. Nguyên tắc: chi tiết nào "quá nhân vật" thì kéo về DST, chi tiết nào "quá tranh phong cảnh" thì kéo về Ghibli — **hai lớp không trộn lẫn trong cùng một sprite**.

### 22.2. Bảng màu, nét mực & vật liệu

| Hạng mục | Quy định |
|---|---|
| Màu viền (ink) | Nâu đen `#241C1A` — **không dùng đen tuyệt đối**; viền 2–3 px (ở hệ số phóng 2×), nét trong 1 px |
| Màu thân/da | Xám ấm, kem đục cho lông mèo/chuột — **không** dùng xanh/tím cho da |
| Màu hệ (nhận diện) | Kim `#C9A227` · Mộc `#4F7A3A` · Thủy `#2E7F9B` · Hỏa `#C8452B` · Thổ `#7B5233` — luôn đi kèm biểu tượng ▲ ✿ ● ◆ ■ (mục 14.7 "Mù màu") |
| Bóng đổ | Mảng cứng một hướng + gạch chéo 2–4 nét ở vùng tối sâu; **không** gradient mịn kiểu 3D |
| Hậu cảnh | Màu nước/gouache: trời, mây, đồi, phố, sông; mép hòa tan (wet-edge); lớp sương mờ ngăn hậu cảnh với sân đấu |
| Hiệu ứng kỹ năng | Cùng ngôn ngữ nét mực với nhân vật: tia nước = vệt mực xanh có giọt; tên lửa = đuôi than hồng; đá vỡ = mảng gạch chéo; **không** neon, **không** particle mịn kiểu 3D |
| Chữ & UI | Font viết tay nét mực mềm; khung giấy ngà; đồng hồ 30 giây vẽ như mặt đồng hồ cũ |

### 22.3. Quy tắc "nhân hóa" (bắt buộc)

| Mã | Quy tắc | Diễn giải |
|---|---|---|
| **H1** | **Dáng người** | Mèo & chuột **đứng thẳng bằng hai chân sau**, đi lại bằng hai chân, có bàn tay 4 ngón để cầm vũ khí/đạo cụ |
| **H2** | **Mặc quần áo như con người** | Áo, quần/váy/dải, tạp dề, giáp, khăn, mũ — cắt may kiểu người, có đường may, nút, vá |
| **H3** | **Mặt luôn lộ** | Đầu mèo/chuột để nguyên: mắt, mũi, râu, hai tai; **không** mũ trùm kín, không mặt nạ che mắt/mũi, không đồ liền thân. Mũ (nếu có) luôn **hở mặt & tai** |
| **H4** | **Đuôi luôn lộ** | Đuôi chui ra qua **lỗ đuôi** ở quần/váy/giáp hoặc vắt ra ngoài áo choàng; đuôi là **bộ phận biểu cảm** (vui vươn, sợ cúp, giận phồng) và **không bao giờ bị che khuất** |
| **H5** | **Không biến về thú** | Cả 3 hình thái tiến hóa vẫn nhân hóa; tiến hóa chỉ **thêm giáp, phụ kiện, hào quang, vũ khí** |
| **H6** | **Đọc được trong 1 giây** | Phân biệt hệ bằng 3 lớp: **màu trang phục + biểu tượng hệ (▲✿●◆■) + đạo cụ/vũ khí**; 5 tướng có 5 dáng đứng khác nhau (22.4) |
| **H7** | **Cỡ trong game** | Chuột thường cao ≈ **1 ô**; Tinh Anh **2×**; Boss **4×** (đúng 7.4/7.5). Mèo trên tường cao ≈ 1,2 ô để thấy rõ trang phục |
| **H8** | **Giới tính rõ ràng (v1.5)** | **Mộc Miêu & Thủy Miêu = nữ**; **Kim Miêu, Hỏa Miêu, Thổ Miêu = nam**. Thể hiện bằng **dáng người + trang phục + phụ kiện** (nữ: dáng mảnh, đường nét mềm, váy/dải lụa/hoa; nam: vai rộng, thân vuông, áo gi-lê/giáp) — **không** dùng màu hồng/xanh sáo rỗng làm dấu hiệu giới tính; vẫn tuân thủ H3 (mặt lộ) và H4 (đuôi lộ). Giới tính **không đổi** qua tiến hóa và **không ảnh hưởng chỉ số** |
| **H9** | **Đặc trưng giống mèo (v1.6)** | Mỗi tướng là **1 giống mèo cảnh phổ biến**: Anh lông ngắn · mèo ta (mướp VN) · Ba Tư · Mỹ lông ngắn · Munchkin. **Đặc trưng giống phải đọc được** qua **tai – mõm – bộ lông – đuôi** (kể cả khi mặc giáp/mũ: mũ luôn hở tai, mõm, đuôi) và **giữ nguyên qua cả 3 bậc tiến hóa**. Không đổi giống theo màn; giống chỉ là cảm hứng tạo hình, **không ảnh hưởng chỉ số** |

> **Ghi chú (v1.4):** rối kim loại, dây leo, tảng đá, tia nước, mũi tên là **đạo cụ/kỹ năng** nên **KHÔNG nhân hóa** — chúng giữ ngôn ngữ nét mực nhưng không mặc quần áo, không có mặt/đuôi.

### 22.4. Tướng mèo — trang phục nhân hóa theo hệ & bậc tiến hóa

| Tướng | Dáng người & trang phục gốc | Tiến hóa bậc 1 | Tiến hóa bậc 2 |
|---|---|---|---|
| **Kim Miêu** (nam) | **Mèo Anh lông ngắn** xám xanh (má bầu, tai nhỏ, lông dày, mắt đồng), vai rộng, đứng nghiêng kiểu **thợ rèn**: áo gi-lê da nâu, tạp dề da, giáp vai đồng, găng hở ngón, khăn quấn cổ; đuôi quấn vòng xích đồng | **Xích Kim Chiến Miêu**: giáp đồng toàn thân, áo choàng đỏ ngắn, mũ trụ hở mặt & hai tai, mắt ánh kim | **Kim Cương Chiến Thần**: giáp pha lê kim cương, áo choàng dài thêu chỉ vàng, vương miện mở, hào quang kim cương |
| **Mộc Miêu** (nữ) | **Mèo mướp ta** (lông vằn xanh rêu, tai nhỏ dựng, đuôi dài thon), dáng mềm kiểu **dân dã**: áo bà ba vải thô màu rêu, quần ống rộng, khăn rằn quấn cổ, giỏ lá sau lưng; đuôi buộc dây leo có lá | **Nữ Thần Rừng Xanh**: áo dài lá xanh, hoa nở quanh tai, chân đất mọc hoa, dây leo phát sáng | **Cổ Thụ Thần**: áo choàng vỏ cây, tán lá lớn sau lưng, rễ quấn cổ chân, dây leo khổng lồ |
| **Thủy Miêu** (nữ) | **Mèo Ba Tư trắng** (lông dài, mũi tẹt, mắt xanh ngọc, đuôi xù), dáng thanh kiểu **ngư dân**: áo sơ mi xanh nhạt xắn tay, quần ngắn, khăn xanh quàng cổ, ủng nước thấp; đuôi trắng buộc dải lụa xanh | **Tinh Linh Sóng Xanh**: váy áo vảy cá xanh ngọc, dải lụa nước bay, vây nước quanh vai | **Long Nữ Biển Cả**: giáp vảy rồng băng, sừng rồng trên đầu (**không che mặt**), vòng nước quay quanh thân |
| **Hỏa Miêu** (nam) | **Mèo Mỹ lông ngắn màu cam** (cơ bắp, mõm vuông rõ, mắt vàng), dáng vươn kiểu **cung thủ du mục**: áo da ngắn tay viền chỉ vàng, khăn đỏ, ống quần quấn vải, bao tên sau lưng; chóp đuôi có búi lửa nhỏ | **Cung Thủ Lửa**: áo da + giáp ngực nhẹ, mũ trùm **hở tai & mặt**, cung lửa, mũi tên xanh lửa | **Phượng Hoàng Chiến Binh**: giáp lông vũ phượng, áo choàng lửa, cánh lửa sau lưng |
| **Thổ Miêu** (nam) | **Mèo Munchkin nâu đất** (bốn chân ngắn, thân dài chắc, mắt tròn), dáng chắc kiểu **thợ mỏ**: áo ghi-lê nâu đất, quần bảo hộ, khăn quấn cổ, balo đá nhỏ; đuôi đeo vòng đá | **Thiết Giáp Sơn Thần**: giáp đá, khiên đá, áo choàng đất, mũ giáp hở mặt | **Thái Sơn Thần**: áo giáp sơn thạch, nắm đấm đá khổng lồ, thân núi non sau lưng, mây núi quấn vai |

**Lưu ý triển khai:**

- **Trang phục gốc** = bộ đồ "nghề nghiệp" dân gian Việt Nam gợi gần gũi (thợ rèn, dân dã, ngư dân, cung thủ, thợ mỏ); **màu chủ đạo của trang phục luôn là màu hệ** (22.2) để nhận diện tức thì.
- **Tiến hóa = mặc thêm giáp/phụ kiện** lên cùng cơ thể nhân hóa; khuôn mặt, hai tai và đuôi **không đổi vị trí, không bị che**.
- **Chân dung & Hồ sơ Mèo (S13):** vẽ bán thân 3/4, luôn thấy **mặt + ít nhất một đoạn đuôi** trong khung; viền vàng khi đã tiến hóa (giữ luật 14.7).
- **Giới tính (v1.5, H8):** **Mộc Miêu & Thủy Miêu = nữ** — dáng mảnh, tay chân thon, mắt to, phụ kiện hoa/lụa/váy (tiến hóa: *Nữ Thần Rừng Xanh, Tinh Linh Sóng Xanh, Long Nữ Biển Cả*); **Kim Miêu, Hỏa Miêu, Thổ Miêu = nam** — vai rộng, thân vuông, áo gi-lê/giáp, tay chân gân hơn (tiến hóa: *Chiến Miêu, Chiến Thần, Cung Thủ, Phượng Hoàng, Sơn Thần*). Text UI xưng **"cô"** với Mộc/Thủy và **"chú"** với Kim/Hỏa/Thổ. Giới tính **không đổi qua tiến hóa** và **không ảnh hưởng chỉ số**.
- **Giống mèo (v1.6, H9):** 5 giống mèo cảnh phổ biến — **Anh lông ngắn** (Kim) · **mướp ta** (Mộc) · **Ba Tư** (Thủy) · **Mỹ lông ngắn** (Hỏa) · **Munchkin** (Thổ). Vẽ đúng **tai – mõm – bộ lông – đuôi** đặc trưng của giống: Anh lông ngắn (má bầu, tai nhỏ, lông dày, mắt đồng), mướp ta (tai nhỏ dựng, lông vằn, đuôi dài thon), Ba Tư (mũi tẹt, lông dài, đuôi xù), Mỹ lông ngắn (mõm vuông, cơ bắp), Munchkin (bốn chân ngắn, thân dài chắc). Giáp/mũ **không được che tai, mõm, đuôi**; đặc trưng giống **giữ nguyên ở cả 3 bậc tiến hóa**.

### 22.5. Quân chuột — tạo hình nhân hóa

(Bảng trang phục đầy đủ ở **mục 7.8**; ngoại hình Tinh Anh ở **7.4**, Boss ở **7.5**.)

- Chuột zombie **khom lưng, tay dài hơn chân**, mặc **áo quần người rách rưới vá víu**, ống quần sộc sệch, có **lỗ đuôi** phía sau.
- **Đầu chuột lộ nguyên**: mặt, mũi nhọn, râu, hai tai — mũ nếu có (mũ trộm, mũ công nhân, mũ tướng, vương miện) đều **hở mặt & tai**.
- **Đuôi dài luôn lộ** phía sau, dùng để biểu cảm: vung khi chạy, xoắn lại khi trúng đòn khắc chế, rũ xuống khi choáng/chết.
- Trang phục mang **màu + dấu hiệu của hệ** để đọc hệ từ xa; trang phục **địa phương hóa theo màn** (21.13).

### 22.6. Bối cảnh 10 thành phố & địa phương hóa

- **Hậu cảnh** vẽ màu nước Ghibli theo bảng màu ở 21.13: trời mây, sông hồ, phố cổ, đồi thông, cầu, chợ nổi…; **tường thành (dải bên TRÁI) & 4 slot tướng** vẽ nét mực DST kèm chi tiết địa danh (Tháp Rùa, cầu Thê Húc, Ngọ Môn, Cầu Rồng, tháp Chăm, hải đăng, đồng hồ Bến Thành, ghe chợ nổi, Cột cờ…).
- **Bố cục khung hình (v1.7):** tường thành chiếm **dải trái** khung hình (4 slot xếp 1 hàng dọc), sân mở ở giữa, **mép xuất quân + hậu cảnh thành phố ở bên phải**; hướng đọc mắt đi từ **phải sang trái** theo đà lao của đàn chuột về phía tường.
- **Trang phục tướng mèo cố định theo hệ** (22.4) — không đổi theo màn, để nhận diện tướng tức thì.
- **Địa phương hóa** thể hiện ở: (1) **trang phục chuột địa phương** theo màn (cột mới ở 21.13), (2) đạo cụ & ốp trang trí trên tường thành, (3) màu trời – nắng – sương của hậu cảnh.
- **Ánh sáng theo giờ trong ngày** gợi ý: M1 sáng sớm Hồ Gươm, M6 sương chiều Đà Lạt, M8 đêm neon Sài Gòn (neon vẫn vẽ nét mực, không dùng glow 3D), M10 hoàng hôn Hoàng thành.

### 22.7. Thông số kỹ thuật sản xuất (đề xuất — chốt khi dựng camera)

| Hạng mục | Đề xuất |
|---|---|
| Tỉ lệ sân | 1 ô = 128 px ở hệ số 1× (sân 7×10 ô = 896×1280 px, camera cuộn ngang nếu cần); xuất sprite @2× |
| Khung sprite | Chuột thường 256×256 · Tinh Anh 384×384 · Boss 512×512 · Mèo 320×320 (đủ chỗ cho đuôi, vũ khí, hào quang) |
| Atlas | 1 atlas/hệ (5 atlas nhân vật) + 1 atlas hậu cảnh/màn; dùng Sprite Atlas v2 của Unity |
| Animation | Idle 6–8 frame · Đi/bay 8 frame · Đòn đánh 6–8 frame · Trúng đòn 2 frame · Chết/tan 6–8 frame · Chủ động 8–12 frame (tất cả **12 fps**) |
| Rig | **Rig xương 2D dùng chung** (gói `com.unity.2d.animation` đã cài) cho thân – tay – chân – đuôi; **trang phục là layer sprite gắn vào rig** để tái sử dụng giữa 3 bậc |
| Chân dung | 512×640 px, nền trong suốt; viền vàng cho bậc đã tiến hóa |
| Số lượng sprite cần | 5 mèo × 3 bậc = **15 bộ**; 7 kẻ thường + 9 kẻ theo màn = **16 bộ**; Tinh Anh 10 màn + Boss 10 màn = **20 bộ** (dùng lại rig, đổi trang phục + màu + đạo cụ) |
| Thứ tự làm | **M1 (Hà Nội) trước** — đủ 5 mèo gốc, 7 chuột thường, Tinh Anh & Boss M1; sau đó M2 → M10 theo lộ trình phát hành (21.14) |

### 22.8. Vì sao chọn phong cách này (liên kết thiết kế & kiểm thử đọc hình)

- **Không nhầm phe:** mèo = nét mực gọn, màu hệ tươi trên nền trầm, đứng thẳng hiên ngang; chuột = xám bẩn, khom, áo rách; hậu cảnh = màu nước sáng, **ít chi tiết ở vùng sân chiến đấu** để không "đấu tranh thị giác" với nhân vật. **Giống mèo (v1.6):** 5 giống cũng cho **5 silhouette khác nhau** (má bầu – tai dựng – mũi tẹt – mõm vuông – chân ngắn) — đọc được ngay cả ở cỡ nhỏ (H9).
- **Nhân hóa tăng biểu cảm:** mặt + đuôi + tay cầm vũ khí cho phép kể chuyện không lời (mèo kiêu hãnh khi tiến hóa, chuột hoảng loạn khi bị khắc chế) — khớp tinh thần "đổi hình ăn mừng" của P6.
- **Bản sắc Việt Nam:** hậu cảnh Ghibli + trang phục người Việt (áo bà ba, khăn rằn, áo dài, nón lá, giáp cấm quân) đưa 9 thành phố vào game mà không cần chữ.
- **Kiểm thử đọc hình (bổ sung cho mục 18):** ở thu nhỏ **0,75×** (mô phỏng mobile), người chơi phải phân biệt đúng **≥ 4/5 hệ** tướng và **phân biệt mèo/chuột** trong 1 giây; nếu không đạt → tăng tương phản màu hệ, phóng to biểu tượng hệ, đơn giản hóa hoa văn trang phục.
- **Không sao chép:** chỉ học *ngôn ngữ thị giác* (nét mực, gạch bóng, màu nước, dáng nhân vật); mọi thiết kế nhân vật – trang phục – bối cảnh là **sáng tạo gốc**, lấy cảm hứng từ văn hóa Việt Nam — **không** dùng lại nhân vật/hình ảnh cụ thể của Don't Starve Together hay Ghibli.

---

## Phụ lục A — Đối chiếu yêu cầu gốc

| Yêu cầu | Vị trí trong tài liệu |
|---|---|
| Cơ chế thủ thành | Mục 3 (vòng lặp, ngân sách thời lượng), 4 (sân mở, **tường bên trái + 4 slot tướng — v1.7**, chuột vào từ bên phải, **tầm bắn theo chiều sâu sân — v1.8**), 7, 13 |
| Phe người chơi: 5 chú mèo có sức mạnh nguyên tố ngũ hành tương khắc | Mục 5 (bảng hệ số 5×5), 6 (5 tướng chi tiết) |
| Phe địch: đàn chuột zombie, có khả năng tấn công tường thành | Mục 4.3, 7.1–7.3 |
| Chuột bị khắc chế bởi sát thương nguyên tố | Mục 5.3 (hiệu ứng Khắc Chế), 7.2 (đặc tính), 13.1 |
| Gồm 20 turn | Mục 8.1 (bảng 20 turn) |
| Turn 9 xuất hiện chuột tinh anh | Mục 7.4, 8.1 (dòng turn 9), 8.3 |
| Turn 15 xuất hiện boss chuột | Mục 7.5, 8.1 (dòng turn 15), 8.3 |
| Ban đầu người chơi được xem thông tin kẻ địch để chọn tướng khắc chế | Mục 9 (Bảng Tình Báo 4 thẻ + phân tích khắc chế), 9.5 |
| Được chọn tối đa 3 tướng khởi đầu | Mục 9.3, 10.2, 10.6 (v1.3: chọn **1, 2 hoặc 3** tướng) |
| Mỗi màn chơi tối đa 4 tướng xuất hiện | Mục 10 (1–3 tướng khởi đầu + tướng triệu hồi qua **Thẻ Triệu Hồi** trong Rương Gỗ; tổng ≤ 4) |
| Sau khi giết quái có khả năng rớt rương nâng cấp kỹ năng cho tướng | Mục 11.1–11.3 (tỉ lệ rớt, giới hạn), 12 (45 buff rương) |
| Bắt buộc chọn 1 trong 3 buff | Mục 11.4 (không hủy, không bỏ qua), 11.5–11.7 |
| Không chọn thì 30 giây sau hệ thống chọn ngẫu nhiên | Mục 11.4 (đồng hồ 30s, cảnh báo 5s, auto-random đều), 17.2 (pseudocode), TC-10, TC-14 |

### Phụ lục A.2 — Đối chiếu yêu cầu bổ sung v1.1

| Yêu cầu (v1.1) | Vị trí trong tài liệu |
|---|---|
| 5 tướng đứng trên tường thành và sử dụng kỹ năng | Mục 4.1 (**4 slot xếp 1 hàng trên tường bên trái — v1.7**), 4.2 (tầm bắn từ chân tường), 6.1–6.6 |
| Hỏa Miêu — cung tên lửa, sát thương Hỏa | Mục 6.5 |
| Mộc Miêu — dây leo trói chân, sát thương Mộc | Mục 6.3, 4.7 (`Trói`) |
| Thủy Miêu — tia nước, sát thương Thủy | Mục 6.4 |
| Thổ Miêu — ném đá, sát thương Thổ | Mục 6.6 |
| Kim Miêu — rối kim loại đi thẳng, sát thương Kim + choáng | Mục 6.2, 17.6 (`puppet_metal`), TC-27 |
| Mỗi tướng 2 lần tiến hóa: lần 1 khi nhận buff nâng cấp thứ 4 | Mục 6.8 (bảng ngưỡng, luật, luồng) |
| Lần 2 khi nhận buff nâng cấp thứ 9 | Mục 6.8, 12.9, 11.5 bước 9, 17.2 `checkEvolution()` |
| Khi tiến hóa đổi ngoại hình | Mục 6.8 (bảng hình thái), 14.5 (wireframe), 14.7 |
| Khi tiến hóa được chọn 1 buff đặc biệt | Mục 6.8, 11.4 (modal 30s), 12.10 (bậc 1), 12.11 (bậc 2), TC-29–TC-32 |
| 10 màn chơi theo văn hóa 9 thành phố lớn Việt Nam | Mục 21 (toàn bộ), 7.7 (kẻ địch mới), 11.2 (ngân sách rương) |
| Màn 1 là hướng dẫn chơi | Mục 21.2 (kịch bản tutorial 7 bước), 21.3 (bảng tổng hợp) |

### Phụ lục A.4 — Đối chiếu yêu cầu bổ sung v1.3

| Yêu cầu (v1.3) | Vị trí trong tài liệu |
|---|---|
| Người chơi có thể chọn 1, 2 hoặc 3 tướng — không bắt buộc đủ 3 | Mục 9.3 (luật chọn), 10.2 (bảng đánh đổi 1/2/3 tướng), 10.6 (đội hình D — 2 tướng), TC-16, TC-41, Q17 |
| Hủy bỏ cơ chế Rương Chiêu Mộ | Mục 10.1/10.3 (ghi rõ đã hủy bỏ), 3.1 (sơ đồ vòng lặp), 8.1/8.4, 11.2/11.4, 14.1 (S8), 17.1–17.2 (`MODAL_RECRUIT` bị bỏ), 17.5 |
| Các tướng còn lại được triệu hồi qua buff triệu hồi tướng trong rương thường | Mục 10.3 (Thẻ Triệu Hồi Tướng trong **Rương Gỗ**: điều kiện, tỉ lệ 100%/50%/0%, vị trí thẻ số 2, modal chọn tướng 30 giây, tổng ≤ 4, không cộng tiến hóa), 10.4 (wireframe), 11.3/11.5 (luật rút thẻ), 17.2 (`maybeInsertSummonCard()`), 17.6 (`card_summon`), TC-15, TC-42→44 |

### Phụ lục A.3 — Đối chiếu yêu cầu bổ sung v1.2

| Yêu cầu (v1.2) | Vị trí trong tài liệu |
|---|---|
| Mỗi màn chơi chỉ kéo dài 5–6 phút | Mục 3.4 (ngân sách thời lượng + nguyên tắc rút gọn), 3.2 (Phase rút gọn), 8.1/8.3 (1 đợt/turn, giãn cách 0,25–0,35s), 13.4 (bảng DPS/thời gian), TC-37 |
| Không cố định làn di chuyển | Mục 4.1 (sân mở, 3 vùng xuất quân, đường đi thẳng tới điểm ngẫu nhiên trên tường), 8.3, 4.2 (không khóa làn), TC-40 |
| Tướng mèo bắn theo đối tượng gần nhất | Mục 4.2 (quy tắc mục tiêu gần nhất trong tầm bắn — v1.8: dải theo chiều sâu), 6.1–6.6, 17.3, TC-23, TC-38 |
| Trừ Kim Miêu — rối chỉ có thể đi thẳng | Mục 4.2 (tia vuông góc **7 ô** — v1.8, hit radius 0,5 ô), 6.2, 17.3, 17.6 (`STRAIGHT_PERPENDICULAR_TO_WALL`), TC-27, TC-39 |

### Phụ lục A.5 — Đối chiếu yêu cầu bổ sung v1.4 (mỹ thuật – tạo hình nhân hóa)

| Yêu cầu (v1.4) | Vị trí trong tài liệu |
|---|---|
| Đồ họa theo kiểu hoạt hình **Don't Starve Together + hoạt hình Ghibli** | Mục 22.1 (công thức pha trộn, tỉ lệ 70/30 – 20/80), 22.2 (bảng màu, nét mực, gạch bóng, hiệu ứng), 22.8 (liên kết thiết kế & kiểm thử đọc hình), 14.7 (phong cách hình ảnh), bảng thông tin đầu tài liệu, mục 1 (tóm tắt + điểm khác biệt 7), 2.1 (trụ cột P8), 20 (v1.4), README |
| Tướng mèo **nhân hóa: mặc quần áo như con người, lộ mặt và đuôi** | Mục 22.3 (quy tắc H1–H7: H2 mặc quần áo người, H3 mặt luôn lộ, H4 đuôi luôn lộ), 22.4 (trang phục 5 tướng × 3 bậc), 6.1 (lưu ý tạo hình), 6.2–6.6 (dòng "Ngoại hình (nhân hóa)"), 6.8 (bảng hình thái + quy tắc tiến hóa), 14.7 (hiển thị), 17.6 (`looks`), S13 (chân dung) |
| Quân lính chuột **nhân hóa tương tự** | Mục 22.3 (áp dụng cho chuột), 22.5, 7.8 (bảng trang phục chuột nhân hóa + 9 kẻ địch theo màn), 7.4 (Tinh Anh), 7.5 (Boss), 7.7 + 21.13 (cột trang phục chuột địa phương theo màn), 14.7 |

### Phụ lục A.6 — Đối chiếu yêu cầu bổ sung v1.5 (giới tính tướng)

| Yêu cầu (v1.5) | Vị trí trong tài liệu |
|---|---|
| **Thủy Miêu** và **Mộc Miêu** là giới tính **nữ** | Mục 6.1 (ghi chú "Giới tính đội hình"), 6.3 (Mộc Miêu — dòng "Giới tính"), 6.4 (Thủy Miêu — dòng "Giới tính"), 6.8 (bảng hình thái + ghi chú giới tính qua tiến hóa), 22.3 (quy tắc H8), 22.4 (bảng trang phục ghi (nữ) + lưu ý triển khai), 14.7 (giới tính & xưng hô), 1 (tóm tắt), 20 (v1.5), README |
| **Kim Miêu, Hỏa Miêu, Thổ Miêu** là giới tính **nam** | Mục 6.1, 6.2 (Kim Miêu), 6.5 (Hỏa Miêu), 6.6 (Thổ Miêu) — dòng "Giới tính"; 6.8, 22.3 (H8), 22.4, 14.7, 1, 20 (v1.5), README |

### Phụ lục A.7 — Đối chiếu yêu cầu bổ sung v1.6 (5 giống mèo phổ biến)

| Yêu cầu (v1.6) | Vị trí trong tài liệu |
|---|---|
| 5 tướng tương ứng **5 giống mèo được nuôi phổ biến** | Mục 6.1 (bảng "Giống mèo của 5 tướng" + nguyên tắc), 6.2–6.6 (dòng "Giống mèo (v1.6)" + dòng "Ngoại hình" cập nhật theo giống), 6.8 (bảng hình thái ghi rõ giống), 22.3 (quy tắc **H9 — Đặc trưng giống mèo**), 22.4 (bảng trang phục + lưu ý triển khai giống), 17.6 (schema `breed`), 19.2 (Q20 — tiêu chí chọn & phương án đổi giống tương đương), 1 (tóm tắt), 20 (v1.6), README |

### Phụ lục A.8 — Đối chiếu yêu cầu bổ sung v1.7 (bố cục sân & 4 slot tướng)

| Yêu cầu (v1.7) | Vị trí trong tài liệu |
|---|---|
| Tướng mèo **xếp 1 hàng trên tường thành, bên trái, gồm 4 slot** | Mục 4.1 (sơ đồ + bảng: **Slot tướng** ① y 8,75 · ② 6,25 · ③ 3,75 · ④ 1,25; **Đặt tướng**), 4.2 (hệ tọa độ & ảnh hưởng chọn slot), 6.1 (lưu ý thiết kế v1.7), 14.3–14.4 (wireframe tường trái, 4 slot), 17.5–17.6 (`slotId` ①–④, `defaultSlot`, `defaultSlotOrder [2,3,1,4]`), 18 (TC-19, TC-45), 19.2 (Q21), 22.6 (bố cục khung hình), 20 (v1.7), README |
| Người chơi **chọn 1 trong 4 vị trí** để đặt tướng mèo | Mục 4.1 (bảng "Đặt tướng": chọn 1 trong 4 slot, mỗi slot 1 tướng, hoán đổi), 4.2 (di chuyển miễn phí giữa 4 slot; gợi ý hiển thị vòng tròn tầm bắn/tia rối), 14.7 (tooltip hướng dẫn), 18 (TC-19, TC-45), 21.2 (bước 4 tutorial) |
| **Zombie di chuyển từ phía bên phải** | Mục 4.1 (bảng: Xuất quân ở mép phải, Đường đi **sang trái**, Tường thành ở mép trái), 4.2 (chuột giảm x), 7.4–7.5 (điểm xuất quân: giữa cạnh phải → giữa tường), 8.1 & 8.3 (vùng xuất quân mép phải; Tinh Anh/Boss/chuột triệu hồi từ cạnh phải), 9.5, 14.3–14.4 (wireframe), 18 (TC-46), 22.6 |

### Phụ lục A.9 — Đối chiếu yêu cầu bổ sung v1.8 (tầm bắn theo chiều sâu)

| Yêu cầu (v1.8) | Vị trí trong tài liệu |
|---|---|
| **Thủy Miêu** và **Hỏa Miêu** có tầm xa nhất — **toàn bản đồ** | Mục 4.2 (bảng tầm: **7 ô — TOÀN BẢN ĐỒ** + giải thích 3 nấc), 6.1 (bảng tổng quan + lưu ý thiết kế), 6.4 (Thủy: ATK/Nhịp/Tầm, Tia Nước, Băng Hà), 6.5 (Hỏa: ATK/Nhịp/Tầm, vai trò), 6.7 (so sánh tầm), 12.3 (`thuy_tia_nhanh` thay `thuy_tam_xa`), 12.10 (`evo_thuy_1c`), 17.3–17.6 (`rangeType: "depthBand"`, `range: 7`), 18 (TC-28, TC-47), 21.3a/21.8–21.9 (luật sân tầm −1 / +1), 20 (v1.8), README |
| **Mộc Miêu** có **tầm kích hoạt từ giữa bản đồ** | Mục 4.2 (bảng: **3,5 ô — TỪ GIỮA BẢN ĐỒ**), 6.1, 6.3 (ATK/Nhịp/Tầm + gợi ý "chốt thứ hai"), 6.7, 17.3, 18 (TC-28), 19.2 (Q22), 21.3a/21.8 (2,5 ô khi Sương Mù) |
| **Kim Miêu** cũng **toàn bản đồ** | Mục 4.2 (bảng: **7 ô — TOÀN BẢN ĐỒ**, tia rối **7 ô**), 6.1, 6.2 (ATK/Nhịp/Tầm, Đòn đánh, thời gian vỡ 2,8 giây), 6.7, 17.3, 17.6 (`lineLength 7.0`, `lifetime 2.8`), 18 (TC-27, TC-39, TC-47), 21.3a/21.8 (6 ô khi Sương Mù) |
| **Thổ Miêu** ngắn nhất — **1/3 bản đồ** | Mục 4.2 (bảng: **≈2,3 ô — 1/3 BẢN ĐỒ**), 6.1, 6.6 (ATK/Nhịp/Tầm + gợi ý: Địa Trấn không phụ thuộc tầm), 6.7, 17.3, 18 (TC-28, TC-47), 19 (R18, Q22), 21.3a/21.8 (1,3 ô khi Sương Mù) |

---

*Hết tài liệu — GDD Mèo Ngũ Hành Thủ Thành v1.8*
