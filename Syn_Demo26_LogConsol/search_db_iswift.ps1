$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=10"

try {
    $conn.Open()
    
    # Lấy danh sách tất cả các bảng và cột kiểu chuỗi
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = @"
        SELECT t.name AS TableName, c.name AS ColumnName
        FROM sys.tables t
        INNER JOIN sys.columns c ON t.object_id = c.object_id
        INNER JOIN sys.types y ON c.user_type_id = y.user_type_id
        WHERE y.name IN ('varchar', 'char', 'nvarchar', 'nchar', 'text', 'ntext')
        ORDER BY TableName
"@
    
    $tables = @()
    $reader = $cmd.ExecuteReader()
    while ($reader.Read()) {
        $tables += [PSCustomObject]@{
            Table = $reader["TableName"]
            Column = $reader["ColumnName"]
        }
    }
    $reader.Close()
    
    Write-Host "Searching for 'ISWIFT' in $($tables.Count) columns..." -ForegroundColor Green
    
    foreach ($item in $tables) {
        $t = $item.Table
        $c = $item.Column
        
        $searchCmd = $conn.CreateCommand()
        $searchCmd.CommandText = "SELECT COUNT(*) FROM [$t] WHERE [$c] LIKE '%ISWIFT%'"
        try {
            $count = $searchCmd.ExecuteScalar()
            if ($count -gt 0) {
                Write-Host "Found in table: [$t], column: [$c] ($count rows)" -ForegroundColor Yellow
            }
        }
        catch {
            # Skip if error (e.g. computed columns)
        }
    }
    
    $conn.Close()
}
catch {
    Write-Host "Lỗi: $_" -ForegroundColor Red
}
