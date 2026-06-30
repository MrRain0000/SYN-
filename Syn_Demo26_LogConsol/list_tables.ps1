$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE' ORDER BY TABLE_NAME"
    $reader = $cmd.ExecuteReader()
    
    Write-Host "=== TABLES ===" -ForegroundColor Green
    while ($reader.Read()) {
        Write-Host $reader["TABLE_NAME"]
    }
    $reader.Close()
    
    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
