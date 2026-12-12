$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$candidates = @(
   'C:\Program Files\Git\cmd\git.exe',
   'C:\Program Files\Git\bin\git.exe',
   'C:\Program Files (x86)\Git\cmd\git.exe',
   (Join-Path $env:LOCALAPPDATA 'Programs\Git\cmd\git.exe')
)
foreach ($p in $candidates) { if (Test-Path $p) { Write-Output ('GIT=' + $p) } }
$gh = Get-Command gh -ErrorAction SilentlyContinue
if ($gh) { Write-Output ('GH=' + $gh.Source) } else { Write-Output 'GH=NONE' }
$root = 'C:\Users\PC\Desktop\2\micro-manager-main'
Write-Output ('DOTGIT=' + (Test-Path (Join-Path $root '.git')))
$top = 'C:\Users\PC\Desktop\2'
Write-Output ('TOP_DOTGIT=' + (Test-Path (Join-Path $top '.git')))
