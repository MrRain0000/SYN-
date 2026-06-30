-- 1. Xóa menu thừa 15.00.35
DELETE FROM sysmenu WHERE id = '15.00.35';
DELETE FROM sysrightmenu WHERE menu_id = '15.00.35';

-- 2. Chuẩn hóa menu chính thức 03.00.30
-- Đảm bảo sysid=0 (ISWIFT), disabled=0, img_code=0, và các trường nullable được set hợp lý
UPDATE sysmenu 
SET 
    sysid = 0,
    disabled = 0,
    img_code = 0,
    vouchercode = ISNULL(vouchercode, ''),
    menu_type = ISNULL(menu_type, ''),
    xtype = ISNULL(xtype, ''),
    img_pos = ISNULL(img_pos, ''),
    link = ISNULL(link, ''),
    type = 'D',
    img_file = 'ISWIFT',
    status = 1
WHERE id = '03.00.30';

-- 3. Phân quyền menu chính thức 03.00.30 cho các user active
-- Xóa quyền cũ để tránh trùng lặp
DELETE FROM sysrightmenu WHERE menu_id = '03.00.30';

-- Thêm quyền mới cho tất cả các tài khoản đang hoạt động (status = 1)
INSERT INTO sysrightmenu (user_id, menu_id, a_view, a_new, a_edit, a_del, a_print, a_view_all, a_edit_all, a_del_all)
SELECT user_id, '03.00.30', 1, 1, 1, 1, 1, 1, 1, 1
FROM vsysuserinfo 
WHERE status = 1;
