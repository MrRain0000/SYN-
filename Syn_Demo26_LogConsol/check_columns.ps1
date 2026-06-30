$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    # Lấy column names của sysmenu
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'sysmenu' ORDER BY ORDINAL_POSITION"
    $reader = $cmd.ExecuteReader()
    
    Write-Host "=== sysmenu columns ===" -ForegroundColor Green
    while ($reader.Read()) {
        Write-Host $reader["COLUMN_NAME"]
    }
    $reader.Close()
    
    # Lấy column names của sysrightmenu
    $cmd2 = $conn.CreateCommand()
    $cmd2.CommandText = "SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'sysrightmenu' ORDER BY ORDINAL_POSITION"
    $reader2 = $cmd2.ExecuteReader()
    
    Write-Host "`n=== sysrightmenu columns ===" -ForegroundColor Green
    while ($reader2.Read()) {
        Write-Host $reader2["COLUMN_NAME"]
    }
    $reader2.Close()
    
    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
