$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$env:PATH = 'C:\Program Files\Git\cmd;C:\Program Files\GitHub CLI;' + $env:PATH
$gh = 'C:\Program Files\GitHub CLI\gh.exe'
$git = 'C:\Program Files\Git\cmd\git.exe'
Set-Location 'C:\Users\PC\Desktop\2'

# GitHub strips the Chinese part of the requested name, producing a trailing '-'.
& $gh 'repo' 'rename' 'Micro-Manager-2.0-CN' '--yes' 2>&1 | Write-Output
Write-Output ('RENAME_EXIT=' + $LASTEXITCODE)

Write-Output '--- final repo ---'
& $gh 'repo' 'view' '--json' 'nameWithOwner,visibility,url,defaultBranchRef' 2>&1 | Write-Output
Write-Output '--- remote ---'
& $git 'remote' '-v' 2>&1 | Write-Output
Write-Output '--- sync state ---'
& $git 'status' '-sb' 2>&1 | Select-Object -First 4 | Write-Output
