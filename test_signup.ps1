$url = "https://x8ki-letl-twmt.n7.xano.io/api:yxe9oBQJ/auth/signup"
$body = @{
    name = "Test"
    email = "test@test.com"
    ra = "123"
    password = "password123"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri $url -Method Post -Body $body -ContentType "application/json"
    Write-Host "Success:"
    Write-Host ($response | ConvertTo-Json)
} catch {
    Write-Host "Error:"
    Write-Host $_.Exception.Response.StatusCode
    $stream = $_.Exception.Response.GetResponseStream()
    $reader = New-Object System.IO.StreamReader($stream)
    $errorMessage = $reader.ReadToEnd()
    Write-Host $errorMessage
}
