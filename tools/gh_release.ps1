$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$env:PATH = 'C:\Program Files\Git\cmd;C:\Program Files\GitHub CLI;' + $env:PATH
$gh = 'C:\Program Files\GitHub CLI\gh.exe'
$setup = 'C:\Users\PC\Desktop\2\dist\Micro-Manager-2.0.3-CN-Setup.exe'
$notes = 'C:\Users\PC\Desktop\2\tools\release_notes.md'
$tag = 'v2.0.3-cn'

Set-Location 'C:\Users\PC\Desktop\2'

$exists = & $gh 'release' 'view' $tag 2>&1
if ($LASTEXITCODE -eq 0) {
   Write-Output 'RELEASE_ALREADY_EXISTS'
} else {
   Write-Output '--- creating release ---'
   & $gh 'release' 'create' $tag $setup '--title' 'Micro-Manager 2.0.3 简体中文版' '--notes-file' $notes 2>&1 | Write-Output
   Write-Output ('CREATE_EXIT=' + $LASTEXITCODE)
}

Write-Output '--- release info ---'
& $gh 'release' 'view' $tag '--json' 'tagName,name,url,assets' 2>&1 | Write-Output
