# 刷新环境变量
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Set-Location "D:\dsh\petlove"

# 删除包含敏感信息的脚本
Write-Host "Removing sensitive file..."
Remove-Item "setup-repo.ps1" -Force

# 重新提交
Write-Host "Re-committing..."
git add -A
git commit -m "Initial commit" --amend

# 推送
Write-Host "Pushing to GitHub..."
git push -u origin main --force

Write-Host ""
Write-Host "=== Done! ==="
Write-Host "Repository: https://github.com/keenlycat/petlov"