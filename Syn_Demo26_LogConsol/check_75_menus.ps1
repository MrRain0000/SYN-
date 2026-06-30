$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    $cmd = $conn.CreateCommand()
    # Check parent menu
    $cmd.CommandText = "SELECT * FROM sysmenu WHERE id = '75.00.00' OR id LIKE '75.%'"
    $reader = $cmd.ExecuteReader()
    Write-Host "=== Menus starting with 75 ===" -ForegroundColor Green
    while ($reader.Read()) {
        Write-Host ("id: " + $reader["id"] + ", id0: " + $reader["id0"] + ", text: " + $reader["text"] + ", controller: " + $reader["controller"] + ", status: " + $reader["status"])
    }
    $reader.Close()

    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
