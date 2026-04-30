#Requires -Version 5.1
<#
  一键：在 GitHub 创建 leihao5223/pangxie-2（若已存在则跳过）并推送当前 main。

  1. 打开 https://github.com/settings/tokens 新建 Classic PAT，勾选 repo。
  2. 在本目录上级（仓库根）PowerShell 执行：
        .\scripts\push-github.ps1 -GitHubToken 'ghp_你的令牌'

  推送完成后远程 URL 会恢复为不含令牌的普通 HTTPS。
#>
param(
  [Parameter(Mandatory = $true)]
  [string]$GitHubToken
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $repoRoot

$owner = 'leihao5223'
$name = 'pangxie-2'

$headers = @{
  Authorization        = "Bearer $GitHubToken"
  Accept               = 'application/vnd.github+json'
  'X-GitHub-Api-Version' = '2022-11-28'
}

$payload = @{
  name        = $name
  description = 'Game lobby (pangxie-2)'
  private     = $false
  auto_init   = $false
} | ConvertTo-Json

try {
  Invoke-RestMethod -Uri 'https://api.github.com/user/repos' -Method Post -Headers $headers -Body $payload -ContentType 'application/json' | Out-Null
  Write-Host '已在 GitHub 上创建仓库。'
}
catch {
  $resp = $_.Exception.Response
  if ($resp -and [int]$resp.StatusCode -eq 422) {
    Write-Host '仓库可能已存在，继续推送。'
  }
  else {
    Write-Host "创建仓库失败: $_"
    throw
  }
}

git remote remove origin 2>$null
git remote add origin "https://github.com/${owner}/${name}.git"

$pushUrl = "https://x-access-token:${GitHubToken}@github.com/${owner}/${name}.git"
git push "$pushUrl" HEAD:main

git remote set-url origin "https://github.com/${owner}/${name}.git"
git branch --set-upstream-to=origin/main main 2>$null

Write-Host "完成。代码已推到 https://github.com/${owner}/${name}"
