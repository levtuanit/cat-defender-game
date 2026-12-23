# docs/art — Bộ brief mỹ thuật 5 tướng mèo (3 bậc tiến hóa)

Nguồn: GDD v1.8 — mục **6.1–6.8** (5 tướng + tiến hóa), **22.1–22.8** (mỹ thuật & tạo hình nhân hóa), **14.7** (mù màu), **17.6** (ID).

## 1. Danh sách brief

| Tướng (ID) | Hệ + biểu tượng | Giống mèo (H9) | Giới tính (H8) | Form 0 → 1 → 2 (GDD 6.8) | File |
|---|---|---|---|---|---|
| **Kim Miêu** (`cat_metal`) | Kim `#C9A227` `▲` | Anh lông ngắn | Nam | Thiết Trảo Kim Miêu → Xích Kim Chiến Miêu → Kim Cương Chiến Thần | `cat_metal.md` |
| **Mộc Miêu** (`cat_wood`) | Mộc `#4F7A3A` `✿` | mướp ta (VN) | Nữ | Sinh Linh Mộc Miêu → Nữ Thần Rừng Xanh → Cổ Thụ Thần | `cat_wood.md` |
| **Thủy Miêu** (`cat_water`) | Thủy `#2E7F9B` `●` | Ba Tư | Nữ | Băng Lãnh Thủy Miêu → Tinh Linh Sóng Xanh → Long Nữ Biển Cả | `cat_water.md` |
| **Hỏa Miêu** (`cat_fire`) | Hỏa `#C8452B` `◆` | Mỹ lông ngắn | Nam | Lôi Hỏa Miêu → Cung Thủ Lửa → Phượng Hoàng Chiến Binh | `cat_fire.md` |
| **Thổ Miêu** (`cat_earth`) | Thổ `#7B5233` `■` | Munchkin | Nam | Nham Thạch Thổ Miêu → Thiết Giáp Sơn Thần → Thái Sơn Thần | `cat_earth.md` |

## 2. File concept & preview

```
cat-defender-game/
  ArtSource/Concepts/
    cat_metal_form0.svg … cat_metal_form2.svg      (15 file SVG concept, viewBox 320×320, xuất 640×640)
    cat_wood_form0.svg  … cat_wood_form2.svg
    cat_water_form0.svg … cat_water_form2.svg
    cat_fire_form0.svg  … cat_fire_form2.svg
    cat_earth_form0.svg … cat_earth_form2.svg
    preview/                                       PNG render từ SVG (xem nhanh, KHÔNG import vào Unity)
      cat_<he>_form<0|1|2>.png                     640×640, nền giấy ngà #E7DDC6
      contact_sheet_5cats_3forms.png                bảng 5 tướng × 3 bậc ở ~0,7× (kiểm thử đọc hình 22.8)
    _tools/
      render_preview.ps1                           render SVG → PNG bằng Edge headless (không cần cài thêm gì)
      contact_sheet.html                           dựng bảng contact sheet
      render_log.txt                               log lần render gần nhất
  docs/art/                                        brief 5 tướng (file này + 5 file cat_*.md)
```

## 3. Quy ước SVG (đúng skill `game-art`)

- `<defs>` có pattern `hatch` (gạch bóng chéo 45°, ink 55%); một số file thêm `check` (khăn rằn) / `scale` (vảy cá–vảy rồng).
- 4 nhóm layer: `<g id="back">` (đuôi, áo choàng, cánh, núi, giỏ/bao tên) → `<g id="flat">` (mảng màu phẳng + viền mực 2–3,5 đơn vị) → `<g id="shade">` (gạch bóng chéo `fill="url(#hatch)"`) → `<g id="ink">` (nét trong 1,6: râu, đường may, vân, nếp).
- **Chỉ dùng màu phẳng** — không gradient, không neon, không glow; "phát sáng" (dây leo Mộc form 1) = đốm sáng `#DCE8A8` có viền mực.
- Viền + nét mực luôn `#241C1A`; màu hệ + biểu tượng `▲ ✿ ● ◆ ■` luôn có trên ngực nhân vật (mù màu — GDD 14.7).
- Mặt, hai tai, đuôi **luôn lộ** ở cả 3 bậc (H3, H4); giống mèo (tai–mõm–lông–đuôi) **không đổi** qua 3 bậc (H9).

## 4. Bảng màu dùng chung (GDD 22.2 + mở rộng cho 5 giống mèo)

| Vai trò | Hex |
|---|---|
| Ink | `#241C1A` |
| Kim | `#C9A227` (đậm `#8A6E1B`) |
| Mộc | `#4F7A3A` (lá non `#6C9450`, tối `#35521F`) |
| Thủy | `#2E7F9B` (sáng `#7FC4C9`, tối `#17505F`) |
| Hỏa | `#C8452B` (lõi lửa `#E8B04A`, tối `#8A2A19`) |
| Thổ | `#7B5233` (sáng `#A9743A`) |
| Lông Kim (Anh lông ngắn) | `#8E99A0` |
| Lông Mộc (mướp ta) | `#A89A6E` + vằn `#5E6B3A` |
| Lông Thủy (Ba Tư) | `#EFE9DB` |
| Lông Hỏa (Mỹ lông ngắn) | `#D98A3A` |
| Lông Thổ (Munchkin) | `#8A6A4A` |
| Kem / vải nền | `#DED5C0` · `#D9CFBA` |
| Đá / kim loại / đồng | `#8E8E86` · `#9AA3A6` · `#A9743A` |
| Nền preview | `#E7DDC6` |

## 5. Thông số sản xuất (GDD 22.7)

| Hạng mục | Giá trị |
|---|---|
| 1 ô | 128 px @1× (sân 7×10 ô = 896×1280); xuất sprite **@2×** |
| Khung mèo | **320×320** @1× → **640×640** @2×, PNG nền trong suốt |
| Mèo cao trong game | ≈ **1,2 ô** (chân chạm đất; pivot ở giữa 2 bàn chân) |
| Animation | **12 fps**: Idle 6–8 · Đi/bay 8 · Đòn đánh 6–8 · Trúng đòn 2 · Chết/tan 6–8 · Chủ động 8–12 |
| Chân dung | `portrait_<catId>_form<0|1|2>.png` 512×640, nền trong suốt, bán thân 3/4, thấy mặt + đoạn đuôi, **viền vàng** khi đã tiến hóa |
| Rig | `com.unity.2d.animation` dùng chung thân–tay–chân–đuôi; **trang phục/giáp/mũ/áo choàng/vũ khí = layer sprite** gắn rig |
| Atlas | `Assets/Art/Atlases/Atlas_Kim|Moc|Thuy|Hoa|Tho.spriteatlas` — 1 atlas/hệ |
| Tên file sprite | `char_<catId>_form<0|1|2>_<anim>_<NN>.png` — vd `char_cat_water_form1_attack_03.png` |
| Số bộ cần | 5 mèo × 3 bậc = **15 bộ** (đúng 22.7) |

## 6. Quy trình & thứ tự làm

1. **Chốt concept** (đã xong — 15 SVG + contact sheet) → 2. duyệt màu/silhouette → 3. vẽ sprite cuối bằng tay
(Aseprite / Photoshop / Procreate, có thể vẽ đè lên preview PNG) → 4. import qua Aseprite Importer / PSD Importer →
5. cắt rig + layer trang phục → 6. kiểm thử đọc hình **0,75×** (≥ 4/5 hệ, phân biệt mèo/chuột trong 1 giây).

> **Preview PNG chỉ để xem nhanh** — SVG là nguồn concept; sprite cuối vẽ tay 12 fps mới import vào Unity.

## 7. Kiểm thử đọc hình 0,75× (GDD 22.8) — kết quả trên contact sheet

| Kiểm thử | Kết quả |
|---|---|
| Phân biệt **≥ 4/5 hệ** tướng (màu + biểu tượng + đạo cụ) | **Đạt 5/5** |
| Phân biệt **mèo / chuột** trong 1 giây | **Đạt** (đứng thẳng, màu hệ tươi, nét gọn) |
| 5 giống mèo ra **5 silhouette khác nhau** (H9) | **Đạt** — má bầu + tai tròn + đuôi dày (Kim) · tai dựng + đuôi thon (Mộc) · mũi tẹt + đuôi xù (Thủy) · đầu vuông + đuôi có búi lửa (Hỏa) · thân thấp + chân ngắn (Thổ) |
| 3 bậc tiến hóa khác nhau rõ trong 1 giây | **Đạt** — thêm giáp/mũ/áo choàng/hào quang/vũ khí, không che mặt–tai–đuôi |

Ghi chú khi lên sprite cuối: ở 0,7×, chi tiết nhỏ (xích đồng trên đuôi Kim, nụ hoa trên đuôi Mộc, chuỗi hạt trên đầu Thủy)
gần như mất → **giữ 3 lớp đọc hình lớn** (màu hệ – biểu tượng – đạo cụ) là đủ; có thể bỏ chi tiết nhỏ khỏi sprite cuối.

## 8. Câu hỏi mở (đề xuất `game-design` chốt)

1. Con rối kim loại / mũi tên / tảng đá / tia nước: tách **VFX riêng** (đề xuất) hay vẽ trong khung 320×320?
2. Mũi tên "xanh lửa" (`#4F8FA8`) của Hỏa form 1–2 có gây nhầm với hệ Thủy không?
3. `✿` (Mộc) màu kem hay màu xanh hệ?
4. "Thân núi non" của Thổ form 2 có được vượt khung 320×320 (tách layer) không?

