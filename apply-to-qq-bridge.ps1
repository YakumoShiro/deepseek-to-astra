<#
.SYNOPSIS
  一键将 chatGPT-Astra（龙鱼）人格卡、立绘、仿真层改造与源码补丁部署到目标 qq-bridge 目录。
.EXAMPLE
  .\apply-to-qq-bridge.ps1 -BridgeDir "..\qq-bridge"
  .\apply-to-qq-bridge.ps1 -BridgeDir "..\qq-bridge" -ResetState
#>
param(
  [Parameter(Mandatory = $true)]
  [string]$BridgeDir,

  [switch]$ResetState
)

$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$BridgePath = (Resolve-Path $BridgeDir).Path

if (-not (Test-Path (Join-Path $BridgePath 'src\bridge.js'))) {
  throw "目标目录不像 qq-bridge 仓库（未找到 src\bridge.js）：$BridgePath"
}

$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$bakDir = Join-Path $BridgePath "backups\pre-astra-$stamp"
New-Item -ItemType Directory -Force -Path $bakDir | Out-Null

Write-Host "[1/5] 备份原版文件到 $bakDir ..."
$backupTargets = @(
  'dsh\agent-presets\qq-chat\agent.cordis.yml',
  'dsh\agent-presets\qq-chat-v2\agent.cordis.yml',
  'src\bridge.js',
  'src\mcp-snowluma-safe.js',
  'src\mcp-web-search-safe.js',
  'src\web-search.js',
  'assets\deepseek娘.png',
  'config.json',
  'state\social-v2.json',
  'state\sessions.json'
)
foreach ($rel in $backupTargets) {
  $full = Join-Path $BridgePath $rel
  if (Test-Path $full) {
    $dest = Join-Path $bakDir ($rel -replace '\\', '__')
    Copy-Item $full $dest -Force
  }
}

Write-Host '[2/5] 写入 chatGPT-Astra 角色卡、立绘与 v1/v2 仿真层预设...'
Copy-Item (Join-Path $RepoRoot 'overlay\roles\chatGPT-Astra.md') (Join-Path $BridgePath 'roles\chatGPT-Astra.md') -Force
Copy-Item (Join-Path $RepoRoot 'overlay\assets\chatGPT-Astra.jpg') (Join-Path $BridgePath 'assets\chatGPT-Astra.jpg') -Force
Copy-Item (Join-Path $RepoRoot 'overlay\dsh\agent-presets\qq-chat\agent.cordis.yml') (Join-Path $BridgePath 'dsh\agent-presets\qq-chat\agent.cordis.yml') -Force
Copy-Item (Join-Path $RepoRoot 'overlay\dsh\agent-presets\qq-chat-v2\agent.cordis.yml') (Join-Path $BridgePath 'dsh\agent-presets\qq-chat-v2\agent.cordis.yml') -Force

Write-Host '[3/5] 应用 qq-bridge 源码无痕补丁（自检形象图 + 工具描述 + 默认触发词）...'
$patchFile = Join-Path $RepoRoot 'patches\qq-bridge-src.patch'
Push-Location $BridgePath
try {
  git apply --reverse --check $patchFile 2>$null
  if ($LASTEXITCODE -eq 0) {
    Write-Host '  - 补丁已应用，跳过重复合入。'
  } else {
    git apply $patchFile
    if ($LASTEXITCODE -ne 0) { throw 'git apply 失败，请检查目标 qq-bridge 版本是否与补丁存在冲突。' }
  }

  Write-Host '[4/5] 重建 DSH agent preset 补丁产物...'
  node scripts/build-agent-preset-patches.mjs
  if ($LASTEXITCODE -ne 0) { throw 'build-agent-preset-patches.mjs 执行失败。' }
} finally {
  Pop-Location
}

Write-Host '[5/5] 写入默认激活角色 state/current-role.json...'
$stateDir = Join-Path $BridgePath 'state'
New-Item -ItemType Directory -Force -Path $stateDir | Out-Null
[System.IO.File]::WriteAllText((Join-Path $stateDir 'current-role.json'), "{`n  `"role`": `"chatGPT-Astra`",`n  `"mode`": `"active`"`n}`n", (New-Object System.Text.UTF8Encoding($false)))

if ($ResetState) {
  Write-Host '  - 已启用 -ResetState：清空旧会话缓存与 DSH 会话映射...'
  [System.IO.File]::WriteAllText((Join-Path $stateDir 'social-v2.json'), "{`n  `"paused`": false,`n  `"conversations`": {}`n}`n", (New-Object System.Text.UTF8Encoding($false)))
  [System.IO.File]::WriteAllText((Join-Path $stateDir 'sessions.json'), "{`n  `"sessions`": {},`n  `"sessionPolicies`": {}`n}`n", (New-Object System.Text.UTF8Encoding($false)))
}

Write-Host ''
Write-Host '部署完成！后续请：'
Write-Host '  1. 对照 config.astra.example.json 更新 qq-bridge/config.json 中的 mustReplyKeywords 与 recommendedKeywords；'
Write-Host '  2. 重启 DSH 与 qq-bridge 使新预设与工具描述生效；'
Write-Host '  3. 将机器人 QQ 头像换成 overlay/assets/chatGPT-Astra.jpg、昵称/群名片改为 chatGPT-Astra。'
