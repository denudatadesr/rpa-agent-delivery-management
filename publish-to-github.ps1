# 发布到 GitHub 脚本
# 用法：在 PowerShell 中运行 .\publish-to-github.ps1

$ErrorActionPreference = "Stop"
$git = "C:\Program Files\Git\bin\git.exe"
$gh = "C:\Program Files\GitHub CLI\gh.exe"
$repoRoot = $PSScriptRoot

Set-Location $repoRoot

Write-Host "检查 GitHub 登录状态..." -ForegroundColor Cyan
& $gh auth status
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "请先登录 GitHub（浏览器授权一次即可）：" -ForegroundColor Yellow
    & $gh auth login -h github.com -p https -w
}

Write-Host ""
Write-Host "创建 GitHub 仓库并推送..." -ForegroundColor Cyan
& $gh repo create rpa-agent-delivery-management `
    --source . `
    --public `
    --description "RPA/Agent 交付管理体系文档库（实在设计器）" `
    --remote origin `
    --push

if ($LASTEXITCODE -eq 0) {
    $url = & $gh repo view --json url -q .url
    Write-Host ""
    Write-Host "发布成功！" -ForegroundColor Green
    Write-Host "仓库地址: $url"
    Write-Host ""
    Write-Host "在另一台电脑同步：" -ForegroundColor Cyan
    Write-Host "  git clone $url"
} else {
    Write-Host "发布失败。若仓库已存在，可手动执行：" -ForegroundColor Red
    Write-Host '  git remote add origin https://github.com/<你的用户名>/rpa-agent-delivery-management.git'
    Write-Host "  git push -u origin main"
}
