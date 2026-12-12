$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$gh = 'C:\Program Files\GitHub CLI\gh.exe'
$git = 'C:\Program Files\Git\cmd\git.exe'
$root = 'C:\Users\PC\Desktop\2'
$repoName = 'Micro-Manager 2.0中文版'
# newly installed tools are not on this shell's PATH yet
$env:PATH = 'C:\Program Files\Git\cmd;C:\Program Files\GitHub CLI;' + $env:PATH
Set-Location $root

Write-Output '--- creating repo and pushing ---'
& $gh 'repo' 'create' $repoName '--public' '--source=.' '--remote=origin' '--push' 2>&1 | Write-Output
Write-Output ('GH_EXIT=' + $LASTEXITCODE)

Write-Output '--- remote ---'
& $git 'remote' '-v' 2>&1 | Write-Output
Write-Output '--- repo info ---'
& $gh 'repo' 'view' 2>&1 | Select-Object -First 12 | Write-Output
