$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT id, text, sysid, controller, img_file, type, xtype FROM sysmenu WHERE controller IN ('dmnk', 'dmnh', 'dmloainh', 'dmct')"
    $reader = $cmd.ExecuteReader()
    Write-Host "=== Menus in System/Dir ===" -ForegroundColor Green
    while ($reader.Read()) {
        Write-Host "------------------------"
        for ($i = 0; $i -lt $reader.FieldCount; $i++) {
            Write-Host ($reader.GetName($i) + ": " + $reader.GetValue($i))
        }
    }
    $reader.Close()

    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
