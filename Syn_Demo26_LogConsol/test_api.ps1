$body = '{"cController":"Dir","cFolder":"dmintern","cPivotText":"","hasData":true,"oMemvars":{"pageIndex":1}}'
try {
    $response = Invoke-WebRequest -Uri 'http://localhost:8080/AppService/WService.asmx/GetDir' -Method Post -ContentType 'application/json' -Body $body
    Write-Host $response.Content
} catch {
    Write-Host $_.Exception.Response.StatusCode.value__
    $stream = $_.Exception.Response.GetResponseStream()
    $reader = New-Object System.IO.StreamReader($stream)
    Write-Host $reader.ReadToEnd()
}
