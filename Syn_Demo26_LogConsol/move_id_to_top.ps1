$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$sql = @"
-- Bước 1: Tạo bảng mới với Id ở đầu (IDENTITY)
IF OBJECT_ID('dbo.Interns_New', 'U') IS NOT NULL
    DROP TABLE dbo.Interns_New;

CREATE TABLE dbo.Interns_New (
    Id                  int             NOT NULL IDENTITY(1,1),
    Name                nvarchar(255)   NOT NULL,
    Gender              nvarchar(10)    NULL,
    Email               nvarchar(255)   NULL,
    Phone               nvarchar(50)    NULL,
    cmnd_so             nvarchar(20)    NULL,
    cmnd_noi_cap        nvarchar(255)   NULL,
    cmnd_ngay_cap       date            NULL,
    cmnd_ngay_hh        date            NULL,
    ma_qg               nvarchar(20)    NULL,
    ma_ttp              nvarchar(20)    NULL,
    ma_dt               nvarchar(20)    NULL,
    dia_chi             nvarchar(500)   NULL,
    School              nvarchar(255)   NULL,
    StartDate           date            NULL,
    EndDate             date            NULL,
    Mentor              nvarchar(100)   NULL,
    Status              nvarchar(50)    NULL,
    Position            nvarchar(100)   NULL,
    Department          nvarchar(100)   NULL,
    EvaluationScore     decimal(5,2)    NULL,
    EvaluationComment   nvarchar(2000)  NULL,
    EvaluationResult    nvarchar(100)   NULL,
    EmergencyName       nvarchar(255)   NULL,
    EmergencyPhone      nvarchar(50)    NULL,
    EmergencyRelation   nvarchar(100)   NULL,
    cv_yn               bit             NULL,
    cccd_photo_yn       bit             NULL,
    giay_gioi_thieu_yn  bit             NULL,
    cam_ket_yn          bit             NULL,
    training_plan       nvarchar(2000)  NULL,
    tasks               nvarchar(2000)  NULL,
    task_eval           nvarchar(2000)  NULL,
    CreatedBy           nvarchar(100)   NULL,
    CreatedDate         datetime        NULL,
    user_id0            int             NULL,
    user_id2            int             NULL,
    datetime0           datetime        NULL,
    datetime2           datetime        NULL,
    CONSTRAINT PK_Interns_New PRIMARY KEY (Id)
);

-- Bước 2: Copy dữ liệu từ bảng cũ (bật IDENTITY_INSERT để giữ nguyên Id)
SET IDENTITY_INSERT dbo.Interns_New ON;

INSERT INTO dbo.Interns_New (
    Id, Name, Gender, Email, Phone, cmnd_so, cmnd_noi_cap, cmnd_ngay_cap, cmnd_ngay_hh,
    ma_qg, ma_ttp, ma_dt, dia_chi, School, StartDate, EndDate, Mentor, Status,
    Position, Department, EvaluationScore, EvaluationComment, EvaluationResult,
    EmergencyName, EmergencyPhone, EmergencyRelation,
    cv_yn, cccd_photo_yn, giay_gioi_thieu_yn, cam_ket_yn,
    training_plan, tasks, task_eval,
    CreatedBy, CreatedDate, user_id0, user_id2, datetime0, datetime2
)
SELECT
    Id, Name, Gender, Email, Phone, cmnd_so, cmnd_noi_cap, cmnd_ngay_cap, cmnd_ngay_hh,
    ma_qg, ma_ttp, ma_dt, dia_chi, School, StartDate, EndDate, Mentor, Status,
    Position, Department, EvaluationScore, EvaluationComment, EvaluationResult,
    EmergencyName, EmergencyPhone, EmergencyRelation,
    cv_yn, cccd_photo_yn, giay_gioi_thieu_yn, cam_ket_yn,
    training_plan, tasks, task_eval,
    CreatedBy, CreatedDate, user_id0, user_id2, datetime0, datetime2
FROM dbo.Interns;

SET IDENTITY_INSERT dbo.Interns_New OFF;

-- Bước 3: Đổi tên bảng cũ thành _Backup, đổi tên bảng mới thành Interns
EXEC sp_rename 'dbo.Interns',     'Interns_Backup';
EXEC sp_rename 'dbo.Interns_New', 'Interns';

-- Kiểm tra kết quả
SELECT COUNT(*) as total_records FROM dbo.Interns;

SELECT TOP 3 
    Id, Name, Email, Phone, Status, user_id0, datetime0
FROM dbo.Interns 
ORDER BY Id;

SELECT 
    ORDINAL_POSITION, COLUMN_NAME, DATA_TYPE,
    COLUMNPROPERTY(OBJECT_ID('Interns'), COLUMN_NAME, 'IsIdentity') as IsIdentity
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_NAME = 'Interns'
ORDER BY ORDINAL_POSITION;
"@

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=30"

try {
    $conn.Open()
    Write-Host "=== Di chuyen cot Id len dau bang Interns ===" -ForegroundColor Yellow
    
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = $sql
    $cmd.CommandTimeout = 60
    
    $reader = $cmd.ExecuteReader()
    
    # Đọc kết quả đầu tiên: total records
    if ($reader.HasRows) {
        while ($reader.Read()) {
            Write-Host ("Total records copied: " + $reader[0]) -ForegroundColor Green
        }
    }
    
    # Kết quả 2: top 3 records
    if ($reader.NextResult()) {
        Write-Host ""
        Write-Host "=== Top 3 records ===" -ForegroundColor Cyan
        while ($reader.Read()) {
            Write-Host ("Id=" + $reader["Id"] + " | Name=" + $reader["Name"] + " | user_id0=" + $reader["user_id0"])
        }
    }
    
    # Kết quả 3: column order
    if ($reader.NextResult()) {
        Write-Host ""
        Write-Host "=== Column order (Id phai o dau) ===" -ForegroundColor Cyan
        while ($reader.Read()) {
            $identity = if ($reader["IsIdentity"] -eq 1) { "[IDENTITY]" } else { "" }
            Write-Host ("Pos " + $reader["ORDINAL_POSITION"] + ": " + $reader["COLUMN_NAME"] + " (" + $reader["DATA_TYPE"] + ") " + $identity)
        }
    }
    
    $reader.Close()
    $conn.Close()
    Write-Host ""
    Write-Host "XONG! Bang Interns da duoc tai cau truc, Id o vi tri dau tien." -ForegroundColor Green
    Write-Host "Bang cu da duoc doi ten thanh Interns_Backup (co the xoa sau khi kiem tra ok)" -ForegroundColor Yellow
}
catch {
    Write-Host "LOI: $_" -ForegroundColor Red
}
