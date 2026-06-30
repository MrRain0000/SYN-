$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT ISNULL(img_file, 'NULL') as img_file, COUNT(*) as qty FROM sysmenu GROUP BY img_file"
    $reader = $cmd.ExecuteReader()
    Write-Host "=== img_file groupings ===" -ForegroundColor Green
    while ($reader.Read()) {
        Write-Host ("img_file: " + $reader["img_file"] + " | Count: " + $reader["qty"])
    }
    $reader.Close()

    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
