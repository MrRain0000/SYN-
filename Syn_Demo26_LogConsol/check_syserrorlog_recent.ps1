$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT TOP 10 datetime0, message, trace FROM syserrorlog ORDER BY datetime0 DESC"
    $reader = $cmd.ExecuteReader()
    Write-Host "=== Recent System Errors ===" -ForegroundColor Green
    while ($reader.Read()) {
        Write-Host "------------------------"
        Write-Host ("Time: " + $reader["datetime0"])
        Write-Host ("Message: " + $reader["message"])
    }
    $reader.Close()

    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
