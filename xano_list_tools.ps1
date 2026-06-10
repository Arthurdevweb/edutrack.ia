$url = "https://x8ki-letl-twmt.n7.xano.io/x2/mcp/meta/mcp/stream"
$token = "eyJhbGciOiJSUzI1NiJ9.eyJ4YW5vIjp7ImRibyI6Im1hc3Rlcjp1c2VyIiwiaWQiOjE3MTQwNSwibmFtZSI6IkFydGh1ciBhdWd1c3RvIEFycnVkYSIsImVtYWlsIjoiYXJ0aHVyYXVndXN0bzE3NkBnbWFpbC5jb20iLCJhY2Nlc3NfdG9rZW4iOnsia2V5aWQiOiIxODcwZTA1My00YzA1LTQ0OTEtODc0MS1hYTEzOTE1MjA1Y2YiLCJzY29wZSI6eyJ0ZW5hbnRfY2VudGVyOmJhY2t1cCI6MTUsInRlbmFudF9jZW50ZXI6ZGVwbG95IjoxNiwidGVuYW50X2NlbnRlcjppbXBlcnNvbmF0ZSI6MTYsInRlbmFudF9jZW50ZXI6bWV0YWRhdGE6YXBpIjowLCJ0ZW5hbnRfY2VudGVyOmxvZyI6MTYsInRlbmFudF9jZW50ZXI6cmJhYyI6MTYsInRlbmFudF9jZW50ZXI6c2VjcmV0cyI6MTUsInRlbmFudF9jbHVzdGVyIjoxNSwidGVuYW50X2NsdXN0ZXI6c2VjcmV0cyI6MTUsInRlbmFudF9jZW50ZXIiOjE1LCJyZWxlYXNlIjoxNSwid29ya3NwYWNlOmFkZG9uIjoxNSwid29ya3NwYWNlOmFwaSI6MTUsIndvcmtzcGFjZTpjb250ZW50IjoxNSwid29ya3NwYWNlOmRhdGFiYXNlIjoxNSwid29ya3NwYWNlOmRhdGFzb3VyY2U6bGl2ZSI6MTUsIndvcmtzcGFjZTpmaWxlIjoxNSwid29ya3NwYWNlOmZ1bmN0aW9uIjoxNSwid29ya3NwYWNlOnNlcnZpY2UiOjE1LCJ3b3Jrc3BhY2U6bG9nIjoxNSwid29ya3NwYWNlOm1pZGRsZXdhcmUiOjE1LCJ3b3Jrc3BhY2U6cmVxdWVzdGhpc3RvcnkiOjE1LCJ3b3Jrc3BhY2U6dGFzayI6MTUsIndvcmtzcGFjZTp0b29sIjoxNSwid29ya3NwYWNlOnJlYWx0aW1lIjoxNSwid29ya3NwYWNlOndvcmtmbG93X3Rlc3QiOjE1fX0sImV4cGlyZXNfYXQiOiIyMDI2LTA2LTEzIDIyOjE5OjE1KzAwMDAifSwiaWF0IjoxNzgwNzg0MzU1LCJuYmYiOjE3ODA3ODQzNTUsImF1ZCI6Inhhbm86bWV0YSJ9.vQLcqU5QkNNelKP7tZWMEw7yd1Wh4hJAAuFJBysjYzeKE284gf_7OfgRbkLWSbQQ9v3PnfMjnZbmMMtQPhsrL_3eE0JLsAnQ_xKJDaZf0Lv49cEgAnfAFLd3hGDxhP_wYZN68WEzpXq3Qfvcef2USn_tlmiKnP8GfgLvwSPsOh81ovntY18-vIMmYmQiBgYcz9DP9iNjPU55da74-vf_hk8BD3XVZ80mSH-i9ziySQ2GfIlZIHOrUpt3-daWd_j4dqcOQ901-ETIgSueWtQZeT6dPm_6Zcb9GHn41tVdoZiDkenMTsXLzlcN48obrsB8prB0pa5PtdU7CjSAv_Y5SV1HXrnli5Gz22QpJ4syBclMYAfFBcxs_oUMkGUHUibOKfyegt1ebdjLQ6do8-xJDYg6APn_Ze1fo5UfaQQ3MpZyQHEEtVaocFZXZeCyk3CGMfiJSI-YiQVctjgllAp6owP6WTTZcWw30DNvrCaeWIk8LywgQzexLdbw96k8AMS5wl4PEoaN2eDicL9NhMHYlzB6uzx_w-0Arui0flTB-WEd9Oi47vzDSE5h4pOIJPReWSToqIBqHiNbG7sJqYljLP7grlYFsK_hUWk02CGJVjOrcp5sLn6FkeJ1cAw-RYCBt8f3Nua4B3IhRv7MQIRx7dMmkGrvgUCBK0x3Tc9gqjQ"

Add-Type -AssemblyName System.Net.Http

function Invoke-MCP {
    param(
        [string]$Url,
        [string]$Token,
        [string]$Body,
        [string]$SessionId = ""
    )
    
    $client = New-Object System.Net.Http.HttpClient
    $client.Timeout = [TimeSpan]::FromSeconds(60)
    
    $request = New-Object System.Net.Http.HttpRequestMessage([System.Net.Http.HttpMethod]::Post, $Url)
    $request.Headers.Add("Authorization", "Bearer $Token")
    $request.Headers.Add("Accept", "application/json, text/event-stream")
    if ($SessionId -ne "") {
        $request.Headers.Add("Mcp-Session-Id", $SessionId)
    }
    $request.Content = New-Object System.Net.Http.StringContent($Body, [System.Text.Encoding]::UTF8, "application/json")
    
    try {
        $response = $client.SendAsync($request, [System.Net.Http.HttpCompletionOption]::ResponseHeadersRead).Result
        $responseBody = $response.Content.ReadAsStringAsync().Result
        
        $sid = ""
        foreach ($header in $response.Headers) {
            if ($header.Key -eq "Mcp-Session-Id") {
                $sid = $header.Value -join ""
                break
            }
        }
        
        return @{
            Status = [int]$response.StatusCode
            Body = $responseBody
            SessionId = $sid
        }
    } finally {
        $client.Dispose()
    }
}

# Step 1: Initialize
Write-Host "=== STEP 1: Initialize ==="
$initResult = Invoke-MCP -Url $url -Token $token -Body '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"antigravity","version":"1.0"}}}'
$sessionId = $initResult.SessionId
Write-Host "Init Status: $($initResult.Status), Session: $sessionId"

# Step 2: Send initialized notification
$null = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body '{"jsonrpc":"2.0","method":"notifications/initialized"}'

# Step 3: List tools that contain "api" or "crud" to find the right tool
Write-Host ""
Write-Host "=== STEP 2: List tools ==="
$toolsResult = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body '{"jsonrpc":"2.0","id":2,"method":"tools/list"}'
Write-Host "Tools Status: $($toolsResult.Status)"

# Parse the response and find API-related tools
$toolsBody = $toolsResult.Body
# Extract tool names from response
$dataLine = ($toolsBody -split "`n" | Where-Object { $_ -match "^data:" }) -replace "^data: ",""
if ($dataLine) {
    $parsed = $dataLine | ConvertFrom-Json
    $apiTools = $parsed.result.tools | Where-Object { $_.name -match "api|Api|endpoint|Endpoint|crud|Crud|addApi" }
    Write-Host "API-related tools found:"
    foreach ($tool in $apiTools) {
        Write-Host "  - $($tool.name): $($tool.description)"
    }
    
    # Also list all tool names for reference
    Write-Host ""
    Write-Host "All available tools:"
    foreach ($tool in $parsed.result.tools) {
        Write-Host "  - $($tool.name)"
    }
}
