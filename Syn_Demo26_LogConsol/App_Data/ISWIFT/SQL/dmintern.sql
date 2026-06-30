USE Syn_Demo26_LogConsol_TT;
GO

-- =============================================================================
-- BƯỚC 1: XÓA BẢNG CŨ VÀ DỮ LIỆU CŨ ĐỂ LÀM SẠCH
-- =============================================================================
IF OBJECT_ID('dbo.Interns', 'U') IS NOT NULL DROP TABLE dbo.Interns;

-- =============================================================================
-- BƯỚC 2: TẠO BẢNG INTERNS MỚI (Khóa chính là ma_tts)
-- =============================================================================
CREATE TABLE dbo.Interns (
    ma_tts             VARCHAR(32) NOT NULL PRIMARY KEY, -- Khóa chính dạng chuỗi (TTS1, TTS2...)
    Name               NVARCHAR(200) NOT NULL,
    Gender             NVARCHAR(20)  NULL,
    Email              NVARCHAR(200) NULL,
    Phone              NVARCHAR(50)  NULL,
    cmnd_so            NVARCHAR(50)  NULL, -- Tương ứng CCCD
    cmnd_noi_cap       NVARCHAR(200) NULL,
    cmnd_ngay_cap      DATE NULL,
    cmnd_ngay_hh       DATE NULL,
    ma_qg              NVARCHAR(50)  NULL, -- Quốc tịch
    ma_ttp             NVARCHAR(50)  NULL, -- Quê quán
    ma_dt              NVARCHAR(50)  NULL, -- Dân tộc
    dia_chi            NVARCHAR(500) NULL,
    School             NVARCHAR(200) NULL,
    StartDate          DATE NULL,
    EndDate            DATE NULL,
    Mentor             NVARCHAR(200) NULL,
    Status             NVARCHAR(50)  NULL CONSTRAINT DF_Interns_Status DEFAULT N'Đang thực tập',
    Position           NVARCHAR(100) NULL,
    Department         NVARCHAR(100) NULL,
    EvaluationScore    DECIMAL(4,2)  NULL,
    EvaluationComment  NVARCHAR(1000) NULL,
    EvaluationResult   NVARCHAR(50)  NULL,
    EmergencyName      NVARCHAR(200) NULL,
    EmergencyPhone     NVARCHAR(50)  NULL,
    EmergencyRelation  NVARCHAR(100) NULL,
    
    -- Hồ sơ (Checkbox Y/N)
    cv_yn              BIT DEFAULT 0,
    cccd_photo_yn      BIT DEFAULT 0,
    giay_gioi_thieu_yn BIT DEFAULT 0,
    cam_ket_yn         BIT DEFAULT 0,
    
    -- Kế hoạch & Nhiệm vụ
    training_plan      NVARCHAR(MAX) NULL,
    tasks              NVARCHAR(MAX) NULL,
    task_eval          NVARCHAR(MAX) NULL,

    -- Log hệ thống
    CreatedBy          NVARCHAR(100) NULL,
    CreatedDate        DATETIME DEFAULT GETDATE(),
    user_id0           INT NULL,
    user_id2           INT NULL,
    datetime0          DATETIME NULL,
    datetime2          DATETIME NULL
);

-- =============================================================================
-- BƯỚC 3: CẤU HÌNH SYSIDENTITY ĐỂ SINH MÃ TTS TỰ ĐỘNG
-- =============================================================================
-- Nếu đã có dòng TTS thì reset về 0, nếu chưa có thì thêm mới
IF EXISTS (SELECT 1 FROM dbo.sysidentity WHERE controller = 'TTS')
    UPDATE dbo.sysidentity SET id = 0 WHERE controller = 'TTS';
ELSE
    INSERT INTO dbo.sysidentity (controller, id) VALUES ('TTS', 0);

-- =============================================================================
-- BƯỚC 4: THIẾT LẬP MENU VÀ PHÂN QUYỀN
-- =============================================================================
DECLARE @MenuId VARCHAR(20) = '03.00.30';
DECLARE @ParentId VARCHAR(20) = '03.00.00';

-- Xóa quyền cũ
DELETE FROM dbo.sysrightmenu WHERE menu_id = @MenuId;
DELETE FROM dbo.sysmenu WHERE id = @MenuId;

-- Thêm menu mới
INSERT INTO dbo.sysmenu (id, id0, text, text2, controller, default_yn, right_yn, status, mobile_yn, iorder)
VALUES (@MenuId, @ParentId, N'Quản lý Thực tập sinh', N'Intern Management', N'dmintern', 1, 1, 1, 1, 0);

-- Cấp quyền cho Admin (user_id = 1)
INSERT INTO dbo.sysrightmenu (user_id, menu_id, a_view, a_new, a_edit, a_del, a_print)
VALUES (1, @MenuId, 1, 1, 1, 1, 1);

PRINT N'Đã tạo lại bảng Interns và cấu hình mã TTS tự động thành công.';
GO
SELECT id, id0, text, controller FROM dbo.sysmenu WHERE controller = 'dmintern'



USE Syn_Demo26_LogConsol_TT;
GO

DECLARE @ParentId VARCHAR(20) = '03.00.00'; -- Thay bằng ID đúng của thư mục Nhân sự vừa tìm ở Bước 2
DECLARE @MenuId   VARCHAR(20) = '03.00.30'; 
DECLARE @UserId   INT         = 1;          -- ID của tài khoản ADMIN bạn đang dùng

-- 1. Xóa sạch dấu vết cũ
DELETE FROM dbo.sysrightmenu WHERE menu_id = @MenuId;
DELETE FROM dbo.sysmenu WHERE id = @MenuId;

-- 2. Thêm lại Menu
INSERT INTO dbo.sysmenu (
    id, id0, text, text2, controller, 
    default_yn, right_yn, status, mobile_yn, iorder, type
)
VALUES (
    @MenuId, @ParentId, N'Quản lý Thực tập sinh', N'Intern Management', N'dmintern', 
    1, 1, 1, 1, 0, N'D'
);

-- 3. Phân quyền cho User Admin
INSERT INTO dbo.sysrightmenu (
    user_id, menu_id, a_view, a_new, a_edit, a_del, a_print
)
VALUES (
    @UserId, @MenuId, 1, 1, 1, 1, 1
);

PRINT N'Menu đã được cài đặt lại!';
GO








USE Syn_Demo26_LogConsol_TT;
GO

DECLARE @MenuId   VARCHAR(20) = '03.00.30'; -- Mã chức năng con
DECLARE @ParentId VARCHAR(20) = '03.00.00'; -- Mã thư mục Nhân sự (theo hình bạn gửi)
DECLARE @UserId    INT         = 1;          -- ID Admin

-- 1. Xóa sạch các mã cũ (cả ở đầu 03 và đầu 30) để không bị rác DB
DELETE FROM dbo.sysrightmenu WHERE menu_id IN ('03.00.30', '30.00.30');
DELETE FROM dbo.sysmenu WHERE id IN ('03.00.30', '30.00.30');

-- 2. Thêm Menu mới vào đúng thư mục Nhân sự
INSERT INTO dbo.sysmenu (
    id, id0, text, text2, controller, 
    type, img_file, status, default_yn, right_yn, 
    mobile_yn, iorder, os
)
VALUES (
    @MenuId, @ParentId, N'Quản lý Thực tập sinh', N'Intern Management', N'dmintern', 
    N'D', N'icoHRx', 1, 1, 1, 
    1, 50, N'Web,App'
);

-- 3. Cấp quyền xem, thêm, sửa, xóa cho Admin
INSERT INTO dbo.sysrightmenu (
    user_id, menu_id, a_view, a_new, a_edit, a_del, a_print, a_view_all, a_edit_all, a_del_all
)
VALUES (
    @UserId, @MenuId, 1, 1, 1, 1, 1, 1, 1, 1
);

PRINT N'Đã cài đặt menu vào mục Nhân sự (03.00.00) thành công!';
GO


SELECT TOP 1 * FROM dbo.Interns
SELECT TOP 10 message, trace, datetime0 
FROM syserrorlog 
WHERE xtype = 'GetDir' 
ORDER BY datetime0 DESC

USE Syn_Demo26_LogConsol_TT;
GO

UPDATE dbo.sysmenu 
SET 
    img_file = 'ISWIFT', -- Đây chính là tên thư mục chứa file XML của bạn
    type = 'D',           -- Đảm bảo loại là Directory
    status = 1
WHERE id = '03.00.30';
GO

UPDATE dbo.sysmenu SET img_file = 'ISWIFT', type = 'D' WHERE id = '03.00.30'

SELECT id, text, controller, img_file, type 
FROM dbo.sysmenu 
WHERE id = '03.00.30' -- Hoặc WHERE controller = 'dmintern'


SELECT TOP 1 message, datetime0 
FROM dbo.syserrorlog 
WHERE xtype = 'GetDir' 
ORDER BY datetime0 DESC

UPDATE sysmenu 
SET sysid = 0, disabled = 0, img_code = 0 
WHERE id = '03.00.30'


USE Syn_Demo26_LogConsol_TT;
GO

DECLARE @MenuId VARCHAR(20) = '03.00.30'; -- Đổi mã menu ở đây

SELECT 
    r.user_id,
    u.username AS [Tên đăng nhập],
    u.nickname AS [Tên hiển thị],
    r.menu_id AS [Mã Menu],
    m.text AS [Tên Menu],
    r.a_view AS [Quyền Xem],
    r.a_new AS [Quyền Thêm],
    r.a_edit AS [Quyền Sửa],
    r.a_del AS [Quyền Xóa],
    r.a_print AS [Quyền In]
FROM dbo.sysrightmenu r
INNER JOIN dbo.sysmenu m ON r.menu_id = m.id
INNER JOIN dbo.sysuserinfo u ON r.user_id = u.user_id
WHERE r.menu_id = @MenuId;

USE Syn_Demo26_LogConsol_TT;
GO

-- =============================================================================
-- KHAI BÁO BIẾN CẤU HÌNH
-- =============================================================================
DECLARE @ParentId    VARCHAR(20)  = '03.00.00'; -- Nhóm cha "Nhân sự"
DECLARE @MenuId      VARCHAR(20)  = '03.00.30'; -- ID menu Thực tập sinh
DECLARE @MenuText    NVARCHAR(100) = N'Quản lý Thực tập sinh';
DECLARE @MenuText2   NVARCHAR(100) = N'Intern Management';
DECLARE @Controller  VARCHAR(50)   = 'dmintern';
DECLARE @VoucherCode VARCHAR(20)   = 'TTS';
DECLARE @IconFile    VARCHAR(50)   = 'icoHRx';
DECLARE @UserId      INT         = 1;         -- ID tài khoản cần cấp quyền trực tiếp

-- =============================================================================
-- 1) XÓA BỎ DỮ LIỆU CŨ / BỊ LỖI ĐỂ LÀM SẠCH
-- =============================================================================
DELETE FROM dbo.sysrightmenu WHERE menu_id = @MenuId;
DELETE FROM dbo.bookmark     WHERE menu_id = @MenuId;
DELETE FROM dbo.sysmenu      WHERE id = @MenuId;

-- =============================================================================
-- 2) THÊM LẠI MENU CHUẨN (ĐẦY ĐỦ CÁC TRƯỜNG, KHÔNG BỊ NULL)
-- =============================================================================
INSERT INTO dbo.sysmenu (
    id, id0, text, text2, sysid, controller, vouchercode, menu_type, xtype,
    img_code, img_file, default_yn, right_yn, disabled, os, status,
    img_pos, type, mobile_yn, iorder, link
)
VALUES (
    @MenuId,       -- id
    @ParentId,     -- id0
    @MenuText,     -- text
    @MenuText2,    -- text2
    0,             -- sysid
    @Controller,   -- controller
    @VoucherCode,  -- vouchercode
    N'',           -- menu_type
    N'',           -- xtype
    0,             -- img_code
    @IconFile,     -- img_file
    1,             -- default_yn
    1,             -- right_yn
    0,             -- disabled
    N'Web,App',    -- os
    1,             -- status (1: Hoạt động)
    N'0,0',        -- img_pos
    N'D',          -- type ('D' nghĩa là Directory/Danh mục)
    1,             -- mobile_yn
    50,            -- iorder
    N''            -- link
);

-- =============================================================================
-- 3) PHÂN QUYỀN TRUY CẬP (sysrightmenu)
-- =============================================================================
-- Cấp quyền đầy đủ cho toàn bộ tài khoản Admin (admin = 1)
INSERT INTO dbo.sysrightmenu (
    user_id, menu_id, a_view, a_new, a_edit, a_del, a_print, a_view_all, a_edit_all, a_del_all
)
SELECT 
    u.user_id, 
    @MenuId, 
    1, 1, 1, 1, 1, 1, 1, 1
FROM dbo.sysuserinfo u 
WHERE u.status = 1 
  AND u.admin = 1
  AND NOT EXISTS (
      SELECT 1 
      FROM dbo.sysrightmenu r 
      WHERE r.user_id = u.user_id 
        AND r.menu_id = @MenuId
  );

-- Cấp quyền cho user_id = 1 nếu chưa có trong danh sách admin ở trên
IF NOT EXISTS (SELECT 1 FROM dbo.sysrightmenu WHERE user_id = @UserId AND menu_id = @MenuId)
BEGIN
    INSERT INTO dbo.sysrightmenu (
        user_id, menu_id, a_view, a_new, a_edit, a_del, a_print, a_view_all, a_edit_all, a_del_all
    )
    VALUES (
        @UserId, @MenuId, 1, 1, 1, 1, 1, 1, 1, 1
    );
END;

-- =============================================================================
-- 4) KHÔI PHỤC LẠI DANH MỤC QUỐC TỊCH (ID 15.00.35)
-- =============================================================================
IF NOT EXISTS (SELECT 1 FROM dbo.sysmenu WHERE id = '15.00.35')
BEGIN
    INSERT INTO dbo.sysmenu (
        id, id0, text, text2, sysid, controller, vouchercode, menu_type, xtype,
        img_code, img_file, default_yn, right_yn, disabled, os, status,
        img_pos, type, mobile_yn, iorder, link
    )
    VALUES (
        '15.00.35', 
        '15.00.00', 
        N'Danh mục quốc tịch', 
        N'Nationality List',
        0, 
        N'dmquocgia', 
        N'', 
        N'', 
        N'', 
        0, 
        N'icoHRx', 
        1, 
        1, 
        0, 
        N'Web,App', 
        1, 
        N'0,0', 
        N' ', 
        1, 
        0, 
        N''
    );

    -- Phân quyền lại cho các admin đối với danh mục quốc tịch
    INSERT INTO dbo.sysrightmenu (user_id, menu_id, a_view, a_new, a_edit, a_del, a_print, a_view_all, a_edit_all, a_del_all)
    SELECT u.user_id, '15.00.35', 1, 1, 1, 1, 1, 1, 1, 1
    FROM dbo.sysuserinfo u 
    WHERE u.status = 1 
      AND u.admin = 1
      AND NOT EXISTS (SELECT 1 FROM dbo.sysrightmenu r WHERE r.user_id = u.user_id AND r.menu_id = '15.00.35');
END;

-- =============================================================================
-- 5) HIỂN THỊ KẾT QUẢ ĐỂ KIỂM TRA
-- =============================================================================
SELECT id, id0, text, sysid, controller, vouchercode, disabled, os, status, type 
FROM dbo.sysmenu 
WHERE id IN (@MenuId, '15.00.35');
