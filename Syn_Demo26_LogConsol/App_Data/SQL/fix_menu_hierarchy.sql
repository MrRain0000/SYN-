-- =============================================================================
-- Sửa menu trái "Chức năng" — gom con vào đúng nhóm (Hệ thống, Nhân sự...)
-- Database: Syn_Demo26_LogConsol_TT
-- Chạy BƯỚC 1 trước, xem kết quả rồi mới chạy BƯỚC 2–3
-- =============================================================================

USE Syn_Demo26_LogConsol_TT;

-- -----------------------------------------------------------------------------
-- BƯỚC 1 — Kiểm tra cây menu (đọc kết quả trước khi sửa)
-- -----------------------------------------------------------------------------

-- 1a) Các nhóm gốc (id0 trống) — phải là Hệ thống, Nhân sự, ...
SELECT id, RTRIM(id0) AS id0, text, controller, type, status
FROM dbo.sysmenu
WHERE status = 1 AND RTRIM(ISNULL(id0, '')) = ''
ORDER BY id;

-- 1b) Menu con Hệ thống — id0 phải = id của dòng "Hệ thống" (thường 00.00.00)
DECLARE @HeThongId VARCHAR(20);
SELECT @HeThongId = id FROM dbo.sysmenu WHERE status = 1 AND text = N'Hệ thống';
SELECT @HeThongId AS HeThongMenuId;

SELECT id, RTRIM(id0) AS id0, text, controller
FROM dbo.sysmenu
WHERE status = 1
  AND (RTRIM(id0) = @HeThongId OR controller = 'sysuserinfo' OR id LIKE '00.%')
ORDER BY id;

-- 1c) Menu bị "lòi" ra ngoài — con nhưng id0 trống (nguyên nhân hay gặp)
SELECT m.id, m.id0, m.text, m.controller, N'Sai: con nhưng id0 trống' AS loi
FROM dbo.sysmenu m
WHERE m.status = 1
  AND RTRIM(ISNULL(m.id0, '')) = ''
  AND m.controller <> ''
  AND m.type IN ('D', 'V', 'F', 'R');

-- 1d) Menu mồ côi — id0 trỏ tới cha không tồn tại
SELECT c.id, c.id0, c.text, c.controller, N'Sai: không tìm thấy menu cha' AS loi
FROM dbo.sysmenu c
WHERE c.status = 1
  AND RTRIM(ISNULL(c.id0, '')) <> ''
  AND NOT EXISTS (SELECT 1 FROM dbo.sysmenu p WHERE p.id = c.id0 AND p.status = 1);

-- 1e) Menu thừa do script cũ (dmintern/m99 ở mức gốc)
SELECT id, id0, text, controller
FROM dbo.sysmenu
WHERE id IN ('m99', 'dmintern', '01.99.99') OR controller IN ('m99', 'dmintern');

-- -----------------------------------------------------------------------------
-- BƯỚC 2 — Dọn menu sai định dạng cũ (an toàn, chỉ xóa id đã biết)
-- -----------------------------------------------------------------------------
DELETE FROM dbo.sysrightmenu WHERE menu_id IN ('m99', 'dmintern', '01.99.99', '15.00.35');
DELETE FROM dbo.bookmark     WHERE menu_id IN ('m99', 'dmintern', '01.99.99', '15.00.35');
DELETE FROM dbo.sysmenu
WHERE id IN ('m99', 'dmintern', '01.99.99', '15.00.35')
   OR controller = 'm99';

-- -----------------------------------------------------------------------------
-- BƯỚC 3 — Sửa id0 cho menu Hệ thống (chỉ chạy nếu BƯỚC 1c có dòng lỗi)
-- Đổi @HeThongId nếu BƯỚC 1b trả id khác 00.00.00
-- -----------------------------------------------------------------------------
/*
DECLARE @HeThongIdFix VARCHAR(20) = '00.00.00';

-- Ví dụ: kéo sysuserinfo vào Hệ thống nếu đang id0 trống
UPDATE dbo.sysmenu
SET id0 = @HeThongIdFix
WHERE status = 1
  AND controller = 'sysuserinfo'
  AND RTRIM(ISNULL(id0, '')) = '';

-- Ví dụ: các menu id 00.xx.xx nhưng id0 trống
UPDATE dbo.sysmenu
SET id0 = @HeThongIdFix
WHERE status = 1
  AND id LIKE '00.%'
  AND id <> @HeThongIdFix
  AND RTRIM(ISNULL(id0, '')) = '';
*/

PRINT N'Xong BƯỚC 1–2. Đăng xuất → xóa cache menu trình duyệt → đăng nhập lại.';
PRINT N'Cache: F12 → Application → Local Storage → xóa key $MENU';
