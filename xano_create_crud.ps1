$url = "https://x8ki-letl-twmt.n7.xano.io/x2/mcp/meta/mcp/stream"
$token = "eyJhbGciOiJSUzI1NiJ9.eyJ4YW5vIjp7ImRibyI6Im1hc3Rlcjp1c2VyIiwiaWQiOjE3MTQwNSwibmFtZSI6IkFydGh1ciBhdWd1c3RvIEFycnVkYSIsImVtYWlsIjoiYXJ0aHVyYXVndXN0bzE3NkBnbWFpbC5jb20iLCJhY2Nlc3NfdG9rZW4iOnsia2V5aWQiOiIxODcwZTA1My00YzA1LTQ0OTEtODc0MS1hYTEzOTE1MjA1Y2YiLCJzY29wZSI6eyJ0ZW5hbnRfY2VudGVyOmJhY2t1cCI6MTUsInRlbmFudF9jZW50ZXI6ZGVwbG95IjoxNiwidGVuYW50X2NlbnRlcjppbXBlcnNvbmF0ZSI6MTYsInRlbmFudF9jZW50ZXI6bWV0YWRhdGE6YXBpIjowLCJ0ZW5hbnRfY2VudGVyOmxvZyI6MTYsInRlbmFudF9jZW50ZXI6cmJhYyI6MTYsInRlbmFudF9jZW50ZXI6c2VjcmV0cyI6MTUsInRlbmFudF9jbHVzdGVyIjoxNSwidGVuYW50X2NsdXN0ZXI6c2VjcmV0cyI6MTUsInRlbmFudF9jZW50ZXIiOjE1LCJyZWxlYXNlIjoxNSwid29ya3NwYWNlOmFkZG9uIjoxNSwid29ya3NwYWNlOmFwaSI6MTUsIndvcmtzcGFjZTpjb250ZW50IjoxNSwid29ya3NwYWNlOmRhdGFiYXNlIjoxNSwid29ya3NwYWNlOmRhdGFzb3VyY2U6bGl2ZSI6MTUsIndvcmtzcGFjZTpmaWxlIjoxNSwid29ya3NwYWNlOmZ1bmN0aW9uIjoxNSwid29ya3NwYWNlOnNlcnZpY2UiOjE1LCJ3b3Jrc3BhY2U6bG9nIjoxNSwid29ya3NwYWNlOm1pZGRsZXdhcmUiOjE1LCJ3b3Jrc3BhY2U6cmVxdWVzdGhpc3RvcnkiOjE1LCJ3b3Jrc3BhY2U6dGFzayI6MTUsIndvcmtzcGFjZTp0b29sIjoxNSwid29ya3NwYWNlOnJlYWx0aW1lIjoxNSwid29ya3NwYWNlOndvcmtmbG93X3Rlc3QiOjE1fX0sImV4cGlyZXNfYXQiOiIyMDI2LTA2LTEzIDIyOjE5OjE1KzAwMDAifSwiaWF0IjoxNzgwNzg0MzU1LCJuYmYiOjE3ODA3ODQzNTUsImF1ZCI6Inhhbm86bWV0YSJ9.vQLcqU5QkNNelKP7tZWMEw7yd1Wh4hJAAuFJBysjYzeKE284gf_7OfgRbkLWSbQQ9v3PnfMjnZbmMMtQPhsrL_3eE0JLsAnQ_xKJDaZf0Lv49cEgAnfAFLd3hGDxhP_wYZN68WEzpXq3Qfvcef2USn_tlmiKnP8GfgLvwSPsOh81ovntY18-vIMmYmQiBgYcz9DP9iNjPU55da74-vf_hk8BD3XVZ80mSH-i9ziySQ2GfIlZIHOrUpt3-daWd_j4dqcOQ901-ETIgSueWtQZeT6dPm_6Zcb9GHn41tVdoZiDkenMTsXLzlcN48obrsB8prB0pa5PtdU7CjSAv_Y5SV1HXrnli5Gz22QpJ4syBclMYAfFBcxs_oUMkGUHUibOKfyegt1ebdjLQ6do8-xJDYg6APn_Ze1fo5UfaQQ3MpZyQHEEtVaocFZXZeCyk3CGMfiJSI-YiQVctjgllAp6owP6WTTZcWw30DNvrCaeWIk8LywgQzexLdbw96k8AMS5wl4PEoaN2eDicL9NhMHYlzB6uzx_w-0Arui0flTB-WEd9Oi47vzDSE5h4pOIJPReWSToqIBqHiNbG7sJqYljLP7grlYFsK_hUWk02CGJVjOrcp5sLn6FkeJ1cAw-RYCBt8f3Nua4B3IhRv7MQIRx7dMmkGrvgUCBK0x3Tc9gqjQ"

Add-Type -AssemblyName System.Net.Http

function Invoke-MCP {
    param([string]$Url, [string]$Token, [string]$Body, [string]$SessionId = "")
    $client = New-Object System.Net.Http.HttpClient
    $client.Timeout = [TimeSpan]::FromSeconds(60)
    $request = New-Object System.Net.Http.HttpRequestMessage([System.Net.Http.HttpMethod]::Post, $Url)
    $request.Headers.Add("Authorization", "Bearer $Token")
    $request.Headers.Add("Accept", "application/json, text/event-stream")
    if ($SessionId -ne "") { $request.Headers.Add("Mcp-Session-Id", $SessionId) }
    $request.Content = New-Object System.Net.Http.StringContent($Body, [System.Text.Encoding]::UTF8, "application/json")
    try {
        $response = $client.SendAsync($request, [System.Net.Http.HttpCompletionOption]::ResponseHeadersRead).Result
        $responseBody = $response.Content.ReadAsStringAsync().Result
        $sid = ""
        foreach ($header in $response.Headers) { if ($header.Key -eq "Mcp-Session-Id") { $sid = $header.Value -join ""; break } }
        return @{ Status = [int]$response.StatusCode; Body = $responseBody; SessionId = $sid }
    } finally { $client.Dispose() }
}

# Initialize
Write-Host "=== Initialize ==="
$initResult = Invoke-MCP -Url $url -Token $token -Body '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"antigravity","version":"1.0"}}}'
$sessionId = $initResult.SessionId
Write-Host "Session: $sessionId"
$null = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body '{"jsonrpc":"2.0","method":"notifications/initialized"}'

$reqId = 2

# =============================================
# CREATE API GROUP: subjects
# =============================================
Write-Host ""
Write-Host "=== Create API Group: subjects ==="
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createApiGroup`",`"arguments`":{`"workspace_id`":163220,`"name`":`"Subjects`",`"description`":`"CRUD API endpoints for managing subjects (disciplinas)`"}}}"
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

# Parse API Group ID for subjects
$dataLine = ($result.Body -split "`n" | Where-Object { $_ -match "^data:" }) -replace "^data: ",""
$parsed = $dataLine | ConvertFrom-Json
$subjectsApiGroupId = ($parsed.result.content[0].text | ConvertFrom-Json).id
Write-Host "Subjects API Group ID: $subjectsApiGroupId"

# =============================================
# CREATE CRUD ENDPOINTS FOR SUBJECTS
# =============================================

# --- GET all subjects ---
Write-Host ""
Write-Host "=== Create GET /subjects ==="
$xsGetAll = 'query \"subjects\" verb=GET {\n  description = \"Lista todas as disciplinas\"\n  input {\n    int page?=1 {\n      description = \"Numero da pagina\"\n    }\n    int per_page?=20 {\n      description = \"Itens por pagina\"\n    }\n  }\n  stack {\n    db.query \"subjects\" {\n      sort = {subjects.id: \"asc\"}\n      return = {\n        type: \"list\"\n        paging: {\n          page: $input.page\n          per_page: $input.per_page\n          totals: true\n        }\n      }\n    } as $subjects\n  }\n  response = $subjects\n}'
$bodyGetAll = "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createAPI`",`"arguments`":{`"workspace_id`":163220,`"api_group_id`":$subjectsApiGroupId,`"xanoscript`":`"$xsGetAll`"}}}"
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $bodyGetAll
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

# --- GET single subject ---
Write-Host ""
Write-Host "=== Create GET /subjects/{id} ==="
$xsGetOne = 'query \"subjects/{subjects_id}\" verb=GET {\n  description = \"Retorna uma disciplina especifica pelo ID\"\n  input {\n    int subjects_id {\n      description = \"ID da disciplina\"\n    }\n  }\n  stack {\n    db.get \"subjects\" {\n      field_name = \"id\"\n      field_value = $input.subjects_id\n    } as $subject\n    precondition ($subject != null) {\n      error_type = \"inputerror\"\n      error = \"Disciplina nao encontrada.\"\n    }\n  }\n  response = $subject\n}'
$bodyGetOne = "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createAPI`",`"arguments`":{`"workspace_id`":163220,`"api_group_id`":$subjectsApiGroupId,`"xanoscript`":`"$xsGetOne`"}}}"
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $bodyGetOne
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

# --- POST create subject ---
Write-Host ""
Write-Host "=== Create POST /subjects ==="
$xsPost = 'query \"subjects\" verb=POST {\n  description = \"Cria uma nova disciplina\"\n  input {\n    text nome filters=trim {\n      description = \"Nome da disciplina\"\n    }\n    text professor filters=trim {\n      description = \"Nome do professor\"\n    }\n    int carga_horaria {\n      description = \"Carga horaria em horas\"\n    }\n    text descricao? filters=trim {\n      description = \"Descricao da disciplina\"\n    }\n    date data_inicio? {\n      description = \"Data de inicio\"\n    }\n    date data_fim? {\n      description = \"Data de termino\"\n    }\n    int user_id {\n      description = \"ID do usuario proprietario\"\n    }\n  }\n  stack {\n    db.add subjects {\n      data = {\n        nome: $input.nome\n        professor: $input.professor\n        carga_horaria: $input.carga_horaria\n        descricao: $input.descricao\n        data_inicio: $input.data_inicio\n        data_fim: $input.data_fim\n        user_id: $input.user_id\n      }\n    } as $new_subject\n  }\n  response = $new_subject\n}'
$bodyPost = "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createAPI`",`"arguments`":{`"workspace_id`":163220,`"api_group_id`":$subjectsApiGroupId,`"xanoscript`":`"$xsPost`"}}}"
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $bodyPost
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

# --- PATCH update subject ---
Write-Host ""
Write-Host "=== Create PATCH /subjects/{id} ==="
$xsPatch = 'query \"subjects/{subjects_id}\" verb=PATCH {\n  description = \"Atualiza uma disciplina existente\"\n  input {\n    int subjects_id {\n      description = \"ID da disciplina\"\n    }\n    text nome? filters=trim {\n      description = \"Nome da disciplina\"\n    }\n    text professor? filters=trim {\n      description = \"Nome do professor\"\n    }\n    int carga_horaria? {\n      description = \"Carga horaria em horas\"\n    }\n    text descricao? filters=trim {\n      description = \"Descricao da disciplina\"\n    }\n    date data_inicio? {\n      description = \"Data de inicio\"\n    }\n    date data_fim? {\n      description = \"Data de termino\"\n    }\n  }\n  stack {\n    db.get \"subjects\" {\n      field_name = \"id\"\n      field_value = $input.subjects_id\n    } as $existing\n    precondition ($existing != null) {\n      error_type = \"inputerror\"\n      error = \"Disciplina nao encontrada.\"\n    }\n    db.edit subjects {\n      field_name = \"id\"\n      field_value = $input.subjects_id\n      data = {\n        nome: $input.nome\n        professor: $input.professor\n        carga_horaria: $input.carga_horaria\n        descricao: $input.descricao\n        data_inicio: $input.data_inicio\n        data_fim: $input.data_fim\n      }\n    } as $updated_subject\n  }\n  response = $updated_subject\n}'
$bodyPatch = "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createAPI`",`"arguments`":{`"workspace_id`":163220,`"api_group_id`":$subjectsApiGroupId,`"xanoscript`":`"$xsPatch`"}}}"
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $bodyPatch
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

# --- DELETE subject ---
Write-Host ""
Write-Host "=== Create DELETE /subjects/{id} ==="
$xsDelete = 'query \"subjects/{subjects_id}\" verb=DELETE {\n  description = \"Deleta uma disciplina\"\n  input {\n    int subjects_id {\n      description = \"ID da disciplina a ser deletada\"\n    }\n  }\n  stack {\n    db.get \"subjects\" {\n      field_name = \"id\"\n      field_value = $input.subjects_id\n    } as $existing\n    precondition ($existing != null) {\n      error_type = \"inputerror\"\n      error = \"Disciplina nao encontrada.\"\n    }\n    db.delete subjects {\n      field_name = \"id\"\n      field_value = $input.subjects_id\n    } as $deleted\n  }\n  response = $deleted\n}'
$bodyDelete = "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createAPI`",`"arguments`":{`"workspace_id`":163220,`"api_group_id`":$subjectsApiGroupId,`"xanoscript`":`"$xsDelete`"}}}"
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $bodyDelete
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

# =============================================
# CREATE API GROUP: academic_tasks
# =============================================
Write-Host ""
Write-Host "=== Create API Group: academic_tasks ==="
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createApiGroup`",`"arguments`":{`"workspace_id`":163220,`"name`":`"Academic Tasks`",`"description`":`"CRUD API endpoints for managing academic tasks (tarefas academicas)`"}}}"
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

$dataLine2 = ($result.Body -split "`n" | Where-Object { $_ -match "^data:" }) -replace "^data: ",""
$parsed2 = $dataLine2 | ConvertFrom-Json
$tasksApiGroupId = ($parsed2.result.content[0].text | ConvertFrom-Json).id
Write-Host "Academic Tasks API Group ID: $tasksApiGroupId"

# =============================================
# CREATE CRUD ENDPOINTS FOR ACADEMIC_TASKS
# =============================================

# --- GET all academic_tasks ---
Write-Host ""
Write-Host "=== Create GET /academic_tasks ==="
$xsGetAllTasks = 'query \"academic_tasks\" verb=GET {\n  description = \"Lista todas as tarefas academicas\"\n  input {\n    int page?=1 {\n      description = \"Numero da pagina\"\n    }\n    int per_page?=20 {\n      description = \"Itens por pagina\"\n    }\n    int subject_id? {\n      description = \"Filtrar por disciplina\"\n    }\n  }\n  stack {\n    db.query \"academic_tasks\" {\n      where = $db.academic_tasks.subject_id ==? $input.subject_id\n      sort = {academic_tasks.data_vencimento: \"asc\"}\n      return = {\n        type: \"list\"\n        paging: {\n          page: $input.page\n          per_page: $input.per_page\n          totals: true\n        }\n      }\n    } as $tasks\n  }\n  response = $tasks\n}'
$bodyGetAllTasks = "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createAPI`",`"arguments`":{`"workspace_id`":163220,`"api_group_id`":$tasksApiGroupId,`"xanoscript`":`"$xsGetAllTasks`"}}}"
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $bodyGetAllTasks
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

# --- GET single academic_task ---
Write-Host ""
Write-Host "=== Create GET /academic_tasks/{id} ==="
$xsGetOneTask = 'query \"academic_tasks/{academic_tasks_id}\" verb=GET {\n  description = \"Retorna uma tarefa academica especifica pelo ID\"\n  input {\n    int academic_tasks_id {\n      description = \"ID da tarefa academica\"\n    }\n  }\n  stack {\n    db.get \"academic_tasks\" {\n      field_name = \"id\"\n      field_value = $input.academic_tasks_id\n    } as $task\n    precondition ($task != null) {\n      error_type = \"inputerror\"\n      error = \"Tarefa academica nao encontrada.\"\n    }\n  }\n  response = $task\n}'
$bodyGetOneTask = "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createAPI`",`"arguments`":{`"workspace_id`":163220,`"api_group_id`":$tasksApiGroupId,`"xanoscript`":`"$xsGetOneTask`"}}}"
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $bodyGetOneTask
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

# --- POST create academic_task ---
Write-Host ""
Write-Host "=== Create POST /academic_tasks ==="
$xsPostTask = 'query \"academic_tasks\" verb=POST {\n  description = \"Cria uma nova tarefa academica\"\n  input {\n    text titulo filters=trim {\n      description = \"Titulo da tarefa\"\n    }\n    text descricao? filters=trim {\n      description = \"Descricao da tarefa\"\n    }\n    date data_vencimento? {\n      description = \"Data de vencimento\"\n    }\n    text status filters=trim {\n      description = \"Status da tarefa (pendente, em_andamento, concluida)\"\n    }\n    int subject_id {\n      description = \"ID da disciplina associada\"\n    }\n  }\n  stack {\n    db.add academic_tasks {\n      data = {\n        titulo: $input.titulo\n        descricao: $input.descricao\n        data_vencimento: $input.data_vencimento\n        status: $input.status\n        subject_id: $input.subject_id\n      }\n    } as $new_task\n  }\n  response = $new_task\n}'
$bodyPostTask = "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createAPI`",`"arguments`":{`"workspace_id`":163220,`"api_group_id`":$tasksApiGroupId,`"xanoscript`":`"$xsPostTask`"}}}"
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $bodyPostTask
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

# --- PATCH update academic_task ---
Write-Host ""
Write-Host "=== Create PATCH /academic_tasks/{id} ==="
$xsPatchTask = 'query \"academic_tasks/{academic_tasks_id}\" verb=PATCH {\n  description = \"Atualiza uma tarefa academica existente\"\n  input {\n    int academic_tasks_id {\n      description = \"ID da tarefa\"\n    }\n    text titulo? filters=trim {\n      description = \"Titulo da tarefa\"\n    }\n    text descricao? filters=trim {\n      description = \"Descricao da tarefa\"\n    }\n    date data_vencimento? {\n      description = \"Data de vencimento\"\n    }\n    text status? filters=trim {\n      description = \"Status da tarefa\"\n    }\n    int subject_id? {\n      description = \"ID da disciplina associada\"\n    }\n  }\n  stack {\n    db.get \"academic_tasks\" {\n      field_name = \"id\"\n      field_value = $input.academic_tasks_id\n    } as $existing\n    precondition ($existing != null) {\n      error_type = \"inputerror\"\n      error = \"Tarefa academica nao encontrada.\"\n    }\n    db.edit academic_tasks {\n      field_name = \"id\"\n      field_value = $input.academic_tasks_id\n      data = {\n        titulo: $input.titulo\n        descricao: $input.descricao\n        data_vencimento: $input.data_vencimento\n        status: $input.status\n        subject_id: $input.subject_id\n      }\n    } as $updated_task\n  }\n  response = $updated_task\n}'
$bodyPatchTask = "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createAPI`",`"arguments`":{`"workspace_id`":163220,`"api_group_id`":$tasksApiGroupId,`"xanoscript`":`"$xsPatchTask`"}}}"
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $bodyPatchTask
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

# --- DELETE academic_task ---
Write-Host ""
Write-Host "=== Create DELETE /academic_tasks/{id} ==="
$xsDeleteTask = 'query \"academic_tasks/{academic_tasks_id}\" verb=DELETE {\n  description = \"Deleta uma tarefa academica\"\n  input {\n    int academic_tasks_id {\n      description = \"ID da tarefa a ser deletada\"\n    }\n  }\n  stack {\n    db.get \"academic_tasks\" {\n      field_name = \"id\"\n      field_value = $input.academic_tasks_id\n    } as $existing\n    precondition ($existing != null) {\n      error_type = \"inputerror\"\n      error = \"Tarefa academica nao encontrada.\"\n    }\n    db.delete academic_tasks {\n      field_name = \"id\"\n      field_value = $input.academic_tasks_id\n    } as $deleted\n  }\n  response = $deleted\n}'
$bodyDeleteTask = "{`"jsonrpc`":`"2.0`",`"id`":$reqId,`"method`":`"tools/call`",`"params`":{`"name`":`"createAPI`",`"arguments`":{`"workspace_id`":163220,`"api_group_id`":$tasksApiGroupId,`"xanoscript`":`"$xsDeleteTask`"}}}"
$result = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $bodyDeleteTask
$reqId++
Write-Host "Status: $($result.Status)"
Write-Host $result.Body

Write-Host ""
Write-Host "=== DONE! All CRUD endpoints created ==="
