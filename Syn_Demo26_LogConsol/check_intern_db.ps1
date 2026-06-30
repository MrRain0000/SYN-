$server = '115.79.197.51'
$db = 'Syn_Demo26_LogConsol_TT'
$user = 'sa'
$pass = 'Admin@1819'

$conn = New-Object System.Data.SqlClient.SqlConnection
$conn.ConnectionString = "Server=$server;Database=$db;User Id=$user;Password=$pass;Connection Timeout=15"

try {
    $conn.Open()
    Write-Host "=== Recent syserrorlog (last 5) ===" -ForegroundColor Green
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT TOP 5 CONVERT(varchar,datetime0,120) as dt, message FROM syserrorlog ORDER BY datetime0 DESC"
    $r = $cmd.ExecuteReader()
    while ($r.Read()) { Write-Host ($r["dt"] + " | " + $r["message"]) }
    $r.Close()

    Write-Host ""
    Write-Host "=== Interns records ===" -ForegroundColor Cyan
    $cmd2 = $conn.CreateCommand()
    $cmd2.CommandText = "SELECT TOP 5 Id, Name, Email, Phone, Status, user_id0, datetime0 FROM dbo.Interns ORDER BY Id DESC"
    $r2 = $cmd2.ExecuteReader()
    while ($r2.Read()) {
        Write-Host ("Id=" + $r2["Id"] + " | Name=" + $r2["Name"] + " | Phone=" + $r2["Phone"] + " | user_id0=" + $r2["user_id0"])
    }
    $r2.Close()
    $conn.Close()
    Write-Host "Done." -ForegroundColor Green
}
catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
