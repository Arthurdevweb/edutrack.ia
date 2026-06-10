$url = "https://x8ki-letl-twmt.n7.xano.io/x2/mcp/meta/mcp/stream"
$token = "eyJhbGciOiJSUzI1NiJ9.eyJ4YW5vIjp7ImRibyI6Im1hc3Rlcjp1c2VyIiwiaWQiOjE3MTQwNSwibmFtZSI6IkFydGh1ciBhdWd1c3RvIEFycnVkYSIsImVtYWlsIjoiYXJ0aHVyYXVndXN0bzE3NkBnbWFpbC5jb20iLCJhY2Nlc3NfdG9rZW4iOnsia2V5aWQiOiIxODcwZTA1My00YzA1LTQ0OTEtODc0MS1hYTEzOTE1MjA1Y2YiLCJzY29wZSI6eyJ0ZW5hbnRfY2VudGVyOmJhY2t1cCI6MTUsInRlbmFudF9jZW50ZXI6ZGVwbG95IjoxNiwidGVuYW50X2NlbnRlcjppbXBlcnNvbmF0ZSI6MTYsInRlbmFudF9jZW50ZXI6bWV0YWRhdGE6YXBpIjowLCJ0ZW5hbnRfY2VudGVyOmxvZyI6MTYsInRlbmFudF9jZW50ZXI6cmJhYyI6MTYsInRlbmFudF9jZW50ZXI6c2VjcmV0cyI6MTUsInRlbmFudF9jbHVzdGVyIjoxNSwidGVuYW50X2NsdXN0ZXI6c2VjcmV0cyI6MTUsInRlbmFudF9jZW50ZXIiOjE1LCJyZWxlYXNlIjoxNSwid29ya3NwYWNlOmFkZG9uIjoxNSwid29ya3NwYWNlOmFwaSI6MTUsIndvcmtzcGFjZTpjb250ZW50IjoxNSwid29ya3NwYWNlOmRhdGFiYXNlIjoxNSwid29ya3NwYWNlOmRhdGFzb3VyY2U6bGl2ZSI6MTUsIndvcmtzcGFjZTpmaWxlIjoxNSwid29ya3NwYWNlOmZ1bmN0aW9uIjoxNSwid29ya3NwYWNlOnNlcnZpY2UiOjE1LCJ3b3Jrc3BhY2U6bG9nIjoxNSwid29ya3NwYWNlOm1pZGRsZXdhcmUiOjE1LCJ3b3Jrc3BhY2U6cmVxdWVzdGhpc3RvcnkiOjE1LCJ3b3Jrc3BhY2U6dGFzayI6MTUsIndvcmtzcGFjZTp0b29sIjoxNSwid29ya3NwYWNlOnJlYWx0aW1lIjoxNSwid29ya3NwYWNlOndvcmtmbG93X3Rlc3QiOjE1fX0sImV4cGlyZXNfYXQiOiIyMDI2LTA2LTEzIDIyOjE5OjE1KzAwMDAifSwiaWF0IjoxNzgwNzg0MzU1LCJuYmYiOjE3ODA3ODQzNTUsImF1ZCI6Inhhbm86bWV0YSJ9.vQLcqU5QkNNelKP7tZWMEw7yd1Wh4hJAAuFJBysjYzeKE284gf_7OfgRbkLWSbQQ9v3PnfMjnZbmMMtQPhsrL_3eE0JLsAnQ_xKJDaZf0Lv49cEgAnfAFLd3hGDxhP_wYZN68WEzpXq3Qfvcef2USn_tlmiKnP8GfgLvwSPsOh81ovntY18-vIMmYmQiBgYcz9DP9iNjPU55da74-vf_hk8BD3XVZ80mSH-i9ziySQ2GfIlZIHOrUpt3-daWd_j4dqcOQ901-ETIgSueWtQZeT6dPm_6Zcb9GHn41tVdoZiDkenMTsXLzlcN48obrsB8prB0pa5PtdU7CjSAv_Y5SV1HXrnli5Gz22QpJ4syBclMYAfFBcxs_oUMkGUHUibOKfyegt1ebdjLQ6do8-xJDYg6APn_Ze1fo5UfaQQ3MpZyQHEEtVaocFZXZeCyk3CGMfiJSI-YiQVctjgllAp6owP6WTTZcWw30DNvrCaeWIk8LywgQzexLdbw96k8AMS5wl4PEoaN2eDicL9NhMHYlzB6uzx_w-0Arui0flTB-WEd9Oi47vzDSE5h4pOIJPReWSToqIBqHiNbG7sJqYljLP7grlYFsK_hUWk02CGJVjOrcp5sLn6FkeJ1cAw-RYCBt8f3Nua4B3IhRv7MQIRx7dMmkGrvgUCBK0x3Tc9gqjQ"

Add-Type -AssemblyName System.Net.Http

# 1. Initialize
$initBody = '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"antigravity","version":"1.0"}}}'
$client = New-Object System.Net.Http.HttpClient
$request = New-Object System.Net.Http.HttpRequestMessage([System.Net.Http.HttpMethod]::Post, $url)
$request.Headers.Add("Authorization", "Bearer $token")
$request.Headers.Add("Accept", "application/json, text/event-stream")
$request.Content = New-Object System.Net.Http.StringContent($initBody, [System.Text.Encoding]::UTF8, "application/json")
$response = $client.SendAsync($request, [System.Net.Http.HttpCompletionOption]::ResponseHeadersRead).Result
$sessionId = ""
foreach ($header in $response.Headers) { if ($header.Key -eq "Mcp-Session-Id") { $sessionId = $header.Value -join ""; break } }
$client.Dispose()

# 2. Notification
$notifBody = '{"jsonrpc":"2.0","method":"notifications/initialized"}'
$client2 = New-Object System.Net.Http.HttpClient
$request2 = New-Object System.Net.Http.HttpRequestMessage([System.Net.Http.HttpMethod]::Post, $url)
$request2.Headers.Add("Authorization", "Bearer $token")
$request2.Headers.Add("Accept", "application/json, text/event-stream")
$request2.Headers.Add("Mcp-Session-Id", $sessionId)
$request2.Content = New-Object System.Net.Http.StringContent($notifBody, [System.Text.Encoding]::UTF8, "application/json")
$response2 = $client2.SendAsync($request2, [System.Net.Http.HttpCompletionOption]::ResponseHeadersRead).Result
$client2.Dispose()

# 3. GetTables
$tablesBody = '{"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"getTables","arguments":{"workspace_id":163220}}}'
$client3 = New-Object System.Net.Http.HttpClient
$request3 = New-Object System.Net.Http.HttpRequestMessage([System.Net.Http.HttpMethod]::Post, $url)
$request3.Headers.Add("Authorization", "Bearer $token")
$request3.Headers.Add("Accept", "application/json, text/event-stream")
$request3.Headers.Add("Mcp-Session-Id", $sessionId)
$request3.Content = New-Object System.Net.Http.StringContent($tablesBody, [System.Text.Encoding]::UTF8, "application/json")

try {
    $response3 = $client3.SendAsync($request3, [System.Net.Http.HttpCompletionOption]::ResponseHeadersRead).Result
    $responseBody3 = $response3.Content.ReadAsStringAsync().Result
    Write-Host $responseBody3
} catch {
    Write-Host "Error: $($_.Exception.Message)"
} finally {
    $client3.Dispose()
}
