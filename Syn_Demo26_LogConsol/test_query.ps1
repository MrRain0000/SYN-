$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    # Check some menus
    Write-Host "=== Active and visible menus in sysmenu ===" -ForegroundColor Green
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT TOP 20 id, id0, text, controller, status, disabled FROM sysmenu WHERE disabled = 0 AND status = 1 ORDER BY id"
    $reader = $cmd.ExecuteReader()
    while ($reader.Read()) {
        Write-Host ("id: " + $reader["id"] + ", id0: " + $reader["id0"] + ", text: " + $reader["text"] + ", controller: " + $reader["controller"] + ", status: " + $reader["status"] + ", disabled: " + $reader["disabled"])
    }
    $reader.Close()

    # Check if there are any rights assigned to user 70 (XHUY)
    Write-Host "=== Rights for user 70 (XHUY) with menu details ===" -ForegroundColor Green
    $cmd.CommandText = @"
SELECT TOP 20 r.menu_id, m.text, m.controller, m.disabled, m.status 
FROM sysrightmenu r 
JOIN sysmenu m ON r.menu_id = m.id 
WHERE r.user_id = 70 AND m.disabled = 0 AND m.status = 1
"@
    $reader = $cmd.ExecuteReader()
    while ($reader.Read()) {
        Write-Host ("menu_id: " + $reader["menu_id"] + ", text: " + $reader["text"] + ", controller: " + $reader["controller"])
    }
    $reader.Close()

    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
