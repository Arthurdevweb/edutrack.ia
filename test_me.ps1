$url = "https://x8ki-letl-twmt.n7.xano.io/api:yxe9oBQJ/auth/me"
$token = "eyJhbGciOiJBMjU2S1ciLCJlbmMiOiJBMjU2Q0JDLUhTNTEyIiwiemlwIjoiREVGIn0.PvpAHaFmp0IF9-aH5Sjr7qmP9xZ_2TwsS6ptttnuzk-R-UcuBvROqQ0oxAGly6kYNI5fPuD_1u1y9QRxpUfXh2-tAhpNI80r.V69wCdX1dtSm1K-9TlFcEQ.Izgn9cFmOp5Lk5wk9KPEj7cubBGAb4a83tvyF2Fuk0QFXAVbq6ORdsbVaRS0m4NWDXGY9l6J5s9SmzUHO-O1RXmtk60sdF22WzeBT3N9xWfTn6_W0ymoctiGIPQNV9hPlr-hU0KOcbHjCJfBXlY7tjqrEJYcfdJgg0gpiY_7Gn8.24TQec5pnj3MnE4ZM-fafqNuMdKtMYWqaePNwPcJFdo"

try {
    $response = Invoke-RestMethod -Uri $url -Method Get -Headers @{ Authorization = "Bearer $token" }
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
