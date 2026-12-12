$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$ErrorActionPreference = 'Continue'
$vsPath = 'C:\Program Files\Microsoft Visual Studio\18\Community'
$proj = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCoreJ_wrap\MMCoreJ_wrap.vcxproj'
$log = 'C:\Users\PC\Desktop\2\tools\core_build3.log'

Push-Location "$vsPath\Common7\Tools"
. .\Launch-VsDevShell.ps1 -VsInstallationPath $vsPath -Arch amd64 -HostArch amd64 | Out-Null
Pop-Location

Write-Output ('VCToolsInstallDir = ' + $env:VCToolsInstallDir)
Write-Output ('VCToolsVersion = ' + $env:VCToolsVersion)

Write-Output '=== Build with VCToolsInstallDir override ==='
& msbuild $proj /t:Build /p:Configuration=Release /p:Platform=x64 `
   /p:VCToolsInstallDir="$env:VCToolsInstallDir" `
   /v:minimal /flp:"LogFile=$log" 2>&1
Write-Output ('CORE_EXIT=' + $LASTEXITCODE)
