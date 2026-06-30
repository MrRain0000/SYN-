$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT * FROM sysmenu WHERE id IN ('00.20.05', '03.00.30')"
    $reader = $cmd.ExecuteReader()
    Write-Host "=== Comparing dmbp and dmintern ===" -ForegroundColor Green
    
    $dmbp = @{}
    $dmintern = @{}
    
    while ($reader.Read()) {
        $id = $reader["id"]
        for ($i = 0; $i -lt $reader.FieldCount; $i++) {
            $name = $reader.GetName($i)
            $val = $reader.GetValue($i)
            if ($val -eq [DBNull]::Value) { $val = "NULL" }
            
            if ($id -eq "00.20.05") {
                $dmbp[$name] = $val
            } else {
                $dmintern[$name] = $val
            }
        }
    }
    $reader.Close()
    
    # In ra so sanh
    $keys = $dmbp.Keys | Sort-Object
    foreach ($k in $keys) {
        $v1 = $dmbp[$k]
        $v2 = $dmintern[$k]
        if ($v1 -ne $v2) {
            Write-Host ("$k : dmbp='$v1' vs dmintern='$v2'") -ForegroundColor Yellow
        } else {
            Write-Host ("$k : same ('$v1')")
        }
    }

    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
