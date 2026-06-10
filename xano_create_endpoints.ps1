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

Write-Host "=== Initialize ==="
$initBody = @{
    jsonrpc = "2.0"
    id = 1
    method = "initialize"
    params = @{
        protocolVersion = "2024-11-05"
        capabilities = @{}
        clientInfo = @{ name = "antigravity"; version = "1.0" }
    }
} | ConvertTo-Json -Depth 5 -Compress
$initResult = Invoke-MCP -Url $url -Token $token -Body $initBody
$sessionId = $initResult.SessionId
Write-Host "Session: $sessionId"
$notifBody = @{ jsonrpc = "2.0"; method = "notifications/initialized" } | ConvertTo-Json -Depth 2 -Compress
$null = Invoke-MCP -Url $url -Token $token -SessionId $sessionId -Body $notifBody

$reqId = 2
$subjectsApiGroupId = 418203
$tasksApiGroupId = 418204
$workspaceId = 163220

function CreateEndpoint($name, $apigroup_id, $xanoscript) {
    Write-Host "=== Create $name ==="
    $bodyObj = @{
        jsonrpc = "2.0"
        id = $global:reqId
        method = "tools/call"
        params = @{
            name = "createAPI"
            arguments = @{
                workspace_id = $workspaceId
                apigroup_id = $apigroup_id
                xanoscript = $xanoscript
            }
        }
    }
    $global:reqId++
    $bodyJson = $bodyObj | ConvertTo-Json -Depth 10 -Compress
    $result = Invoke-MCP -Url $global:url -Token $global:token -SessionId $global:sessionId -Body $bodyJson
    Write-Host "Status: $($result.Status)"
    Write-Host $result.Body
    Write-Host ""
}

# =============================================
# CREATE CRUD ENDPOINTS FOR SUBJECTS
# =============================================

$xsGetAll = @"
query "subjects" verb=GET {
  description = "Lista todas as disciplinas"
  input {
    int page?=1 { description = "Numero da pagina" }
    int per_page?=20 { description = "Itens por pagina" }
  }
  stack {
    db.query "subjects" {
      sort = {subjects.id: "asc"}
      return = {
        type: "list"
        paging: { page: `$input.page, per_page: `$input.per_page, totals: true }
      }
    } as `$subjects
  }
  response = `$subjects
}
"@
CreateEndpoint "GET /subjects" $subjectsApiGroupId $xsGetAll

$xsGetOne = @"
query "subjects/{subjects_id}" verb=GET {
  description = "Retorna uma disciplina especifica pelo ID"
  input {
    int subjects_id { description = "ID da disciplina" }
  }
  stack {
    db.get "subjects" {
      field_name = "id"
      field_value = `$input.subjects_id
    } as `$subject
    precondition (`$subject != null) {
      error_type = "inputerror"
      error = "Disciplina nao encontrada."
    }
  }
  response = `$subject
}
"@
CreateEndpoint "GET /subjects/{id}" $subjectsApiGroupId $xsGetOne

$xsPost = @"
query "subjects" verb=POST {
  description = "Cria uma nova disciplina"
  input {
    text nome filters=trim { description = "Nome da disciplina" }
    text professor filters=trim { description = "Nome do professor" }
    int carga_horaria { description = "Carga horaria em horas" }
    text descricao? filters=trim { description = "Descricao da disciplina" }
    date data_inicio? { description = "Data de inicio" }
    date data_fim? { description = "Data de termino" }
    int user_id { description = "ID do usuario proprietario" }
  }
  stack {
    db.add subjects {
      data = {
        nome: `$input.nome
        professor: `$input.professor
        carga_horaria: `$input.carga_horaria
        descricao: `$input.descricao
        data_inicio: `$input.data_inicio
        data_fim: `$input.data_fim
        user_id: `$input.user_id
      }
    } as `$new_subject
  }
  response = `$new_subject
}
"@
CreateEndpoint "POST /subjects" $subjectsApiGroupId $xsPost

$xsPatch = @"
query "subjects/{subjects_id}" verb=PATCH {
  description = "Atualiza uma disciplina existente"
  input {
    int subjects_id { description = "ID da disciplina" }
    text nome? filters=trim { description = "Nome da disciplina" }
    text professor? filters=trim { description = "Nome do professor" }
    int carga_horaria? { description = "Carga horaria em horas" }
    text descricao? filters=trim { description = "Descricao da disciplina" }
    date data_inicio? { description = "Data de inicio" }
    date data_fim? { description = "Data de termino" }
  }
  stack {
    db.get "subjects" {
      field_name = "id"
      field_value = `$input.subjects_id
    } as `$existing
    precondition (`$existing != null) {
      error_type = "inputerror"
      error = "Disciplina nao encontrada."
    }
    db.edit subjects {
      field_name = "id"
      field_value = `$input.subjects_id
      data = {
        nome: `$input.nome
        professor: `$input.professor
        carga_horaria: `$input.carga_horaria
        descricao: `$input.descricao
        data_inicio: `$input.data_inicio
        data_fim: `$input.data_fim
      }
    } as `$updated_subject
  }
  response = `$updated_subject
}
"@
CreateEndpoint "PATCH /subjects/{id}" $subjectsApiGroupId $xsPatch

$xsDelete = @"
query "subjects/{subjects_id}" verb=DELETE {
  description = "Deleta uma disciplina"
  input {
    int subjects_id { description = "ID da disciplina a ser deletada" }
  }
  stack {
    db.get "subjects" {
      field_name = "id"
      field_value = `$input.subjects_id
    } as `$existing
    precondition (`$existing != null) {
      error_type = "inputerror"
      error = "Disciplina nao encontrada."
    }
    db.delete subjects {
      field_name = "id"
      field_value = `$input.subjects_id
    } as `$deleted
  }
  response = `$deleted
}
"@
CreateEndpoint "DELETE /subjects/{id}" $subjectsApiGroupId $xsDelete

# =============================================
# CREATE CRUD ENDPOINTS FOR ACADEMIC_TASKS
# =============================================

$xsGetAllTasks = @"
query "academic_tasks" verb=GET {
  description = "Lista todas as tarefas academicas"
  input {
    int page?=1 { description = "Numero da pagina" }
    int per_page?=20 { description = "Itens por pagina" }
    int subject_id? { description = "Filtrar por disciplina" }
  }
  stack {
    db.query "academic_tasks" {
      where = `$db.academic_tasks.subject_id ==? `$input.subject_id
      sort = {academic_tasks.data_vencimento: "asc"}
      return = {
        type: "list"
        paging: { page: `$input.page, per_page: `$input.per_page, totals: true }
      }
    } as `$tasks
  }
  response = `$tasks
}
"@
CreateEndpoint "GET /academic_tasks" $tasksApiGroupId $xsGetAllTasks

$xsGetOneTask = @"
query "academic_tasks/{academic_tasks_id}" verb=GET {
  description = "Retorna uma tarefa academica especifica pelo ID"
  input {
    int academic_tasks_id { description = "ID da tarefa academica" }
  }
  stack {
    db.get "academic_tasks" {
      field_name = "id"
      field_value = `$input.academic_tasks_id
    } as `$task
    precondition (`$task != null) {
      error_type = "inputerror"
      error = "Tarefa academica nao encontrada."
    }
  }
  response = `$task
}
"@
CreateEndpoint "GET /academic_tasks/{id}" $tasksApiGroupId $xsGetOneTask

$xsPostTask = @"
query "academic_tasks" verb=POST {
  description = "Cria uma nova tarefa academica"
  input {
    text titulo filters=trim { description = "Titulo da tarefa" }
    text descricao? filters=trim { description = "Descricao da tarefa" }
    date data_vencimento? { description = "Data de vencimento" }
    text status filters=trim { description = "Status da tarefa (pendente, em_andamento, concluida)" }
    int subject_id { description = "ID da disciplina associada" }
  }
  stack {
    db.add academic_tasks {
      data = {
        titulo: `$input.titulo
        descricao: `$input.descricao
        data_vencimento: `$input.data_vencimento
        status: `$input.status
        subject_id: `$input.subject_id
      }
    } as `$new_task
  }
  response = `$new_task
}
"@
CreateEndpoint "POST /academic_tasks" $tasksApiGroupId $xsPostTask

$xsPatchTask = @"
query "academic_tasks/{academic_tasks_id}" verb=PATCH {
  description = "Atualiza uma tarefa academica existente"
  input {
    int academic_tasks_id { description = "ID da tarefa" }
    text titulo? filters=trim { description = "Titulo da tarefa" }
    text descricao? filters=trim { description = "Descricao da tarefa" }
    date data_vencimento? { description = "Data de vencimento" }
    text status? filters=trim { description = "Status da tarefa" }
    int subject_id? { description = "ID da disciplina associada" }
  }
  stack {
    db.get "academic_tasks" {
      field_name = "id"
      field_value = `$input.academic_tasks_id
    } as `$existing
    precondition (`$existing != null) {
      error_type = "inputerror"
      error = "Tarefa academica nao encontrada."
    }
    db.edit academic_tasks {
      field_name = "id"
      field_value = `$input.academic_tasks_id
      data = {
        titulo: `$input.titulo
        descricao: `$input.descricao
        data_vencimento: `$input.data_vencimento
        status: `$input.status
        subject_id: `$input.subject_id
      }
    } as `$updated_task
  }
  response = `$updated_task
}
"@
CreateEndpoint "PATCH /academic_tasks/{id}" $tasksApiGroupId $xsPatchTask

$xsDeleteTask = @"
query "academic_tasks/{academic_tasks_id}" verb=DELETE {
  description = "Deleta uma tarefa academica"
  input {
    int academic_tasks_id { description = "ID da tarefa a ser deletada" }
  }
  stack {
    db.get "academic_tasks" {
      field_name = "id"
      field_value = `$input.academic_tasks_id
    } as `$existing
    precondition (`$existing != null) {
      error_type = "inputerror"
      error = "Tarefa academica nao encontrada."
    }
    db.delete academic_tasks {
      field_name = "id"
      field_value = `$input.academic_tasks_id
    } as `$deleted
  }
  response = `$deleted
}
"@
CreateEndpoint "DELETE /academic_tasks/{id}" $tasksApiGroupId $xsDeleteTask

Write-Host "=== DONE ==="
