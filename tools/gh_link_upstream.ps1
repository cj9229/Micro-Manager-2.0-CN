$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$env:PATH = 'C:\Program Files\Git\cmd;C:\Program Files\GitHub CLI;' + $env:PATH
$gh = 'C:\Program Files\GitHub CLI\gh.exe'
$git = 'C:\Program Files\Git\cmd\git.exe'
Set-Location 'C:\Users\PC\Desktop\2'

Write-Output '--- repo metadata ---'
& $gh 'repo' 'edit' `
   '--description' 'Micro-Manager 2.0.3 简体中文汉化版（源码与 Windows 安装包）' `
   '--homepage' 'https://github.com/micro-manager/micro-manager' `
   '--add-topic' 'micro-manager' '--add-topic' 'microscopy' '--add-topic' 'chinese' 2>&1 | Write-Output

Write-Output '--- final metadata ---'
& $gh 'repo' 'view' '--json' 'nameWithOwner,description,homepageUrl,visibility' 2>&1 | Write-Output
