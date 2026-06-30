$files = @(
    "App_Data\ISWIFT\Dir\dmintern.xml",
    "App_Data\ISWIFT\Grid\dmintern.xml",
    "App_Data\ISWIFT\Filter\dmintern.xml",
    "App_Data\ISWIFT\Lookup\dmintern.xml",
    "App_Data\ISWIFT\Report\dmintern.xml"
)

foreach ($f in $files) {
    if (Test-Path $f) {
        $c = Get-Content $f -Raw
        $c = $c -replace 'fieldKey="MA_TTS"', 'fieldKey="Id"'
        $c = $c -replace 'fileFieldId0="MA_TTS"', 'fileFieldId0="Id"'
        $c = $c -replace '@MA_TTS', '@Id'
        $c = $c -replace '<field name="MA_TTS"', '<field name="Id"'
        $c = $c -replace 'order="MA_TTS"', 'order="Id"'
        $c = $c -replace 'MA_TTS <> @Id', 'Id <> @Id'
        $c = $c -replace 'MA_TTS = #@@table', 'Id = #@@table'
        $c = $c -replace '= MA_TTS', '= Id'
        $c = $c -replace '<text v="Mã TTS" e="ID"></text>', '<text v="Id" e="Id"></text>'
        $c = $c -replace '<text v="Mã TTS" e="Id"></text>', '<text v="Id" e="Id"></text>'
        $c = $c -replace 'ma_tts', 'Id'
        $c = $c -replace 'MA_TTS', 'Id'
        
        Set-Content $f $c -Encoding UTF8
        Write-Host "Updated $f"
    }
}
