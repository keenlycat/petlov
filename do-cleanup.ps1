$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
Set-Location "D:\dsh\petlove"

# 删除所有临时脚本
Remove-Item "cleanup.ps1" -Force -ErrorAction SilentlyContinue
Remove-Item "final-cleanup.ps1" -Force -ErrorAction SilentlyContinue

# 提交更改
& git add -A
& git commit -m "Remove temp scripts"
& git push

Write-Host ""
Write-Host "=== Final repository contents ==="
& git ls-files

Write-Host ""
Write-Host "=== Repository URL ==="
Write-Host "https://github.com/keenlycat/petlov"