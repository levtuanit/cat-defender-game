# docs/art — Bộ brief 5 tướng mèo (CHIBI · 3 cấp độ, vẽ lại theo ảnh tham chiếu)

> **Đợt 2 (bản này):** vẽ lại toàn bộ 15 model theo **ảnh tham chiếu chibi fantasy** (3 hàng cấp độ × 5 cột tướng).
> Bản cũ (phong cách Don't Starve ink 70/30 GDD 22.1) vẫn còn trong lịch sử git (commit `051010f`).
> Nguồn: GDD v1.8 — 6.1–6.8 (5 tướng + tiến hoá), 22.2–22.3 (H1–H9), 22.7 (thông số), 22.8 (đọc hình), 14.7 (mù màu).

## 1. Danh sách brief & bản vẽ

| Tướng (ID) | Hệ + biểu tượng | Giống mèo (H9) · Giới tính | Vũ khí theo ảnh | Cấp 1 → 2 → 3 | Brief |
|---|---|---|---|---|---|
| **Hỏa Miêu** (`cat_fire`) | Hỏa `#C8452B` `◆` | Mỹ lông ngắn (cam) · Nam | **cung tên lửa** | cung gỗ → cung lửa + giáp da → cung phượng hoàng + cánh lửa | `cat_fire.md` |
| **Thủy Miêu** (`cat_water`) | Thủy `#2E7F9B` `●` | Ba Tư (trắng) · Nữ | **trượng băng → kiếm băng** | trượng gỗ + tinh thể → trượng băng + vòng đầu → vương miện băng + kiếm băng + vòng nước | `cat_water.md` |
| **Mộc Miêu** (`cat_wood`) | Mộc `#4F7A3A` `✿` | mướp ta · Nữ | **trượng lá** | trượng mầm lá → trượng hoa + cành nhánh → trượng ngọc lá + tán lá + dây leo | `cat_wood.md` |
| **Kim Miêu** (`cat_metal`) | Kim `#C9A227` `▲` | Anh lông ngắn (xám) · Nam | **kiếm & khiên** | kiếm gỗ + khiên gỗ → kiếm thép + khiên diện → kiếm ánh sáng + giáp vàng + hào quang | `cat_metal.md` |
| **Thổ Miêu** (`cat_earth`) | Thổ `#7B5233` `■` | Munchkin (nâu) · Nam | **búa đá** | búa gỗ → búa đá chiến → búa rune + sét | `cat_earth.md` |

## 2. File concept & công cụ

```
cat-defender-game/
  ArtSource/Concepts/
    cat_fire_form0|1|2.svg · cat_water_form0|1|2.svg · cat_wood_form0|1|2.svg
    cat_metal_form0|1|2.svg · cat_earth_form0|1|2.svg        15 SVG (viewBox 320×320, xuất 640×640)
    preview/  cat_<he>_form<0|1|2>.png (640×640, nền giấy ngà)
              contact_sheet_5cats_3forms.png   bảng 3 cấp × 5 tướng (~0,7×) — kiểm thử đọc hình
    _tools/   gen_chibi_concepts.ps1   SINH 15 SVG chibi (sửa thông số/màu → chạy lại là xong)
              render_preview.ps1        SVG → PNG bằng Edge headless (không cần cài thêm gì)
              contact_sheet.html        dựng bảng 3 hàng cấp độ × 5 cột tướng (nền rừng)
              render_log.txt
  docs/art/   README.md (file này) + cat_fire|water|wood|metal|earth .md
```

**Quy trình:** sửa `_tools/gen_chibi_concepts.ps1` → chạy script (sinh SVG) → chạy `render_preview.ps1` (sinh PNG + contact sheet).
Không cần Python/Node/Inkscape — chỉ cần Microsoft Edge (có sẵn trên Windows).

## 3. Ngôn ngữ tạo hình chibi (theo ảnh tham chiếu)

| Hạng mục | Quy ước |
|---|---|
| Tỉ lệ | **Đầu ≈ 50% chiều cao** (đầu 126×132; tổng ≈ 240/320 đơn vị); thân nhỏ, tay chân ngắn, bàn tay 4 ngón |
| Mắt | To, tròn: tròng `#FFFDF6` + mống mắt màu hệ + đồng tử đứng + **2 đốm highlight trắng**; má hồng `#F2A79A` opacity 0.5 |
| Viền | Ink nâu đen `#2A211C`, viền ngoài **2,6–3,5** (mảnh, bo tròn), nét trong 1,6–2 |
| Tô màu | **Mảng phẳng** + 1 lớp **bóng mềm** (opacity) + highlight; **không gradient, không neon** |
| "Phát sáng" | Mô phỏng bằng **mảng phẳng trong suốt + sparkle + vòng nét đứt** (hào quang/vòng nước/ngọc lá/sét) |
| Hướng nhìn | Chính diện (thấy cả 2 mắt), vũ khí ở **tay phải** (phía phải khung), đuôi vắt **trái** — lật sprite bằng `scale.x = -1` khi cần |
| Biểu tượng hệ | `▲ ✿ ● ◆ ■` luôn có trên ngực/khiên (mù màu — GDD 14.7) |
| Cấp độ | Lông/màu hệ/giống mèo **không đổi** qua 3 cấp; cấp độ thể hiện bằng **giáp – phụ kiện – vũ khí – hào quang**; mặt, tai, đuôi **luôn lộ** (H3–H5) |

## 4. Bảng màu (hex)

| Vai trò | Hex |
|---|---|
| Ink | `#2A211C` |
| Kim | `#C9A227` · `#E8C24A` · `#FFF3C0` |
| Mộc | `#4F7A3A` · `#7FAE55` · glow `#C8E070`/`#D8F090` |
| Thủy | `#2E7F9B` · `#7FC4C9` · băng `#8FD3E8`/`#DCF2FA` |
| Hỏa | `#C8452B` · `#E05A2B` · lửa `#FF8A2B`/`#FFD27A` · vàng `#F5C64A` |
| Thổ | `#7B5233` · `#A9743A` · đá `#B9B4A8`/`#A9A49A` · rune/sét `#FFE680` |
| Lông Kim (Anh lông ngắn) | `#A9B4BC` |
| Lông Mộc (mướp ta) | `#B7B07A` + vằn `#7A8A46` |
| Lông Thủy (Ba Tư) | `#F6F1E6` |
| Lông Hỏa (Mỹ lông ngắn) | `#F0A046` + vằn `#D2762A` |
| Lông Thổ (Munchkin) | `#A77F52` + vằn `#7E5A34` |
| Mõm / tay / tai trong | Hỏa `#FCEBD2` · Thủy `#FFFCF2` · Mộc `#F3EDD2` · Kim `#F0E9D8` · Thổ `#EBD8B4` |
| Nền preview | `#E7DDC6` |

## 5. Thông số sản xuất (GDD 22.7)

| Hạng mục | Giá trị |
|---|---|
| 1 ô | 128 px @1× (sân 7×10 ô = 896×1280); xuất sprite **@2×** |
| Khung mèo | **320×320** @1× → **640×640** @2×, PNG nền trong suốt; mèo cao ≈ **1,2 ô** (Thổ ≈ 1,1 ô) |
| Pivot | Giữa 2 bàn chân (Hỏa/Thủy/Mộc/Kim y ≈ 300/320 · Thổ y ≈ 286/320) |
| Animation | **12 fps**: Idle 6–8 · Đi/bay 8 · Đòn đánh 6–8 · Trúng đòn 2 · Chết/tan 6–8 · Chủ động 8–12 |
| Chân dung | `portrait_<catId>_form<0|1|2>.png` 512×640, nền trong suốt, bán thân 3/4, thấy mặt + đoạn đuôi, **viền vàng** khi tiến hoá |
| Rig | `com.unity.2d.animation` dùng chung; **trang phục/giáp/phụ kiện/vũ khí/fx = layer sprite** gắn rig (đã liệt kê layer từng tướng trong brief) |
| Atlas | `Assets/Art/Atlases/Atlas_Kim|Moc|Thuy|Hoa|Tho.spriteatlas` — 1 atlas/hệ |
| Tên file sprite | `char_<catId>_form<0|1|2>_<anim>_<NN>.png` — vd `char_cat_water_form2_attack_03.png` |
| Số bộ cần | 5 mèo × 3 cấp = **15 bộ** (đúng 22.7) |

## 6. Kiểm thử đọc hình 0,75× (GDD 22.8) — kết quả trên contact sheet

| Kiểm thử | Kết quả |
|---|---|
| Phân biệt **≥ 4/5 hệ** (màu + biểu tượng + vũ khí) | **Đạt 5/5** |
| Phân biệt **mèo / chuột** trong 1 giây | **Đạt** (mèo chibi đứng thẳng, màu hệ tươi; chuột xám bẩn, khom — giữ nguyên từ bản trước) |
| 5 giống mèo ra **5 silhouette khác nhau** (H9) | **Đạt** — tai tròn + đuôi dày (Kim) · tai dựng + đuôi thon (Mộc) · mũi tẹt + đuôi xù (Thủy) · đầu vuông + búi lửa đuôi (Hỏa) · chân ngắn thấp (Thổ) |
| 3 cấp độ khác nhau rõ trong 1 giây | **Đạt** — cấp 1 = đồ vải + vũ khí gỗ; cấp 2 = giáp mỏng + vũ khí kim loại/đá; cấp 3 = giáp vàng/rune + vũ khí phát sáng + hào quang |

## 7. ⚠️ Sai lệch so với GDD (đề xuất `game-design` cập nhật)

| Điểm | GDD v1.8 | Bản chibi theo ảnh | Đề xuất |
|---|---|---|---|
| Phong cách | 22.1: 70% Don't Starve (nét mực gai góc, gạch bóng chéo) / 30% Ghibli; 22.2: không glow | **Chibi fantasy**: viền mảnh, mảng phẳng + bóng mềm, highlight mắt, hào quang phẳng | Vá 22.1–22.2 theo phong cách chibi (hoặc ghi rõ "concept tham chiếu", sprite cuối vẽ lại theo 22 nếu muốn giữ style cũ) |
| Vũ khí Kim | 6.2: **rối kim loại** | **kiếm + khiên** | Chốt (a) đổi sang kiếm+khiên, hoặc (b) giữ rối và vẽ lại chibi |
| Vũ khí Thủy | 6.4: **tia nước** từ tướng | **trượng băng → kiếm băng** | Giữ trượng/kiếm là đạo cụ, VFX đòn đánh vẫn là tia nước phóng ra |
| Vũ khí Thổ | 6.6: **ném đá tảng** AoE | **búa đá** | Giữ búa làm đạo cụ; VFX đòn đánh vẫn là tảng đá nổ AoE |
| Mũi tên Hỏa cấp 2–3 | 6.8: "mũi tên xanh lửa" | **lửa đỏ–vàng** (theo ảnh) | Bỏ chi tiết xanh lửa cho khỏi nhầm hệ Thủy |
| Tên hình thái | 6.8: Thiết Trảo Kim Miêu, Xích Kim Chiến Miêu… | Nhãn ảnh: Tân thủ → Trung cấp → Tiến hoá tối thượng | Giữ tên hình thái GDD 6.8 cho cấp 2–3, dùng "Tân thủ / Trung cấp / Tiến hoá tối thượng" làm nhãn cấp UI |

## 8. Câu hỏi mở

1. Chốt 4 điểm lệch vũ khí/phong cách ở mục 7 (Kim, Thủy, Thổ, style).
2. Có giữ **hào quang / vòng nước / cánh lửa / tán lá** ở cấp 3 thành layer riêng (`fx_*`) để bật/tắt theo animation không? *Đề xuất: có.*
3. `cat_water` cấp 3: vòng nước cần **2 layer** (nửa sau + nửa trước) để nhân vật nằm giữa vòng — xác nhận khi dựng rig.

