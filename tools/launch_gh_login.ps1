$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$gh = 'C:\Program Files\GitHub CLI\gh.exe'
if (-not (Test-Path $gh)) { Write-Output 'NO_GH'; exit 2 }
$argsLine = '/K "' + $gh + '" auth login --hostname github.com --git-protocol https --web'
$p = Start-Process -FilePath 'C:\Windows\System32\cmd.exe' -ArgumentList $argsLine -PassThru -WindowStyle Normal
Write-Output ('LOGIN_WINDOW_PID=' + $p.Id)
