$url = "https://x8ki-letl-twmt.n7.xano.io/api:yxe9oBQJ/auth/signup"
$randomId = Get-Random
$body = @{
    name = "Test User"
    email = "test$randomId@test.com"
    field_value = "ra$randomId"
    ra = "ra$randomId"
    password = "password123A"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri $url -Method Post -Body $body -ContentType "application/json"
    Write-Host "Success:"
    Write-Host ($response | ConvertTo-Json)
} catch {
    Write-Host "Error:"
    Write-Host $_.Exception.Response.StatusCode
    $stream = $_.Exception.Response.GetResponseStream()
    if ($stream) {
        $reader = New-Object System.IO.StreamReader($stream)
        $errorMessage = $reader.ReadToEnd()
        Write-Host $errorMessage
    } else {
        Write-Host $_.Exception.Message
    }
}
