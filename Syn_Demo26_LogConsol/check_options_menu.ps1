$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    $cmd = $conn.CreateCommand()
    
    # Check if rights exist for 00.30.00
    $cmd.CommandText = "SELECT COUNT(*) FROM sysrightmenu WHERE menu_id = '00.30.00'"
    $count = $cmd.ExecuteScalar()
    Write-Host "Total users with rights to 00.30.00: $count"

    # Check XHUY (user_id = 70) specifically
    $cmd.CommandText = "SELECT COUNT(*) FROM sysrightmenu WHERE menu_id = '00.30.00' AND user_id = 70"
    $hasRight = $cmd.ExecuteScalar()
    Write-Host "Does user 70 have rights? $hasRight"

    if ($hasRight -eq 0) {
        Write-Host "Granting rights to 00.30.00 to all active users..." -ForegroundColor Yellow
        $cmd.CommandText = @"
INSERT INTO sysrightmenu (user_id, menu_id, a_view, a_new, a_edit, a_del, a_print, a_view_all, a_edit_all, a_del_all)
SELECT user_id, '00.30.00', 1, 1, 1, 1, 1, 1, 1, 1
FROM vsysuserinfo 
WHERE status = 1 
  AND user_id NOT IN (SELECT user_id FROM sysrightmenu WHERE menu_id = '00.30.00')
"@
        $affected = $cmd.ExecuteNonQuery()
        Write-Host "Granted rights to $affected users."
    }

    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
