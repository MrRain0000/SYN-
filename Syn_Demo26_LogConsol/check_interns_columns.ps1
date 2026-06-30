$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT COLUMN_NAME, DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'Interns' ORDER BY ORDINAL_POSITION"
    $reader = $cmd.ExecuteReader()
    
    Write-Host "=== Interns columns ===" -ForegroundColor Green
    while ($reader.Read()) {
        Write-Host ($reader["COLUMN_NAME"] + " (" + $reader["DATA_TYPE"] + ")")
    }
    $reader.Close()
    
    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
