$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT TOP 1 trace, datetime0 FROM syserrorlog WHERE message = 'Object reference not set to an instance of an object.' AND CONVERT(date, datetime0) = '2026-06-15' ORDER BY datetime0 DESC"
    $reader = $cmd.ExecuteReader()
    Write-Host "=== Trace for NullReferenceException ===" -ForegroundColor Green
    if ($reader.Read()) {
        Write-Host ("Time: " + $reader["datetime0"])
        Write-Host ("Trace:`n" + $reader["trace"])
    }
    $reader.Close()

    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
