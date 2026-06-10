$content = Get-Content .\tables_result.txt -Raw
$data = $content | ConvertFrom-Json
$data.result | Select-Object id, name
