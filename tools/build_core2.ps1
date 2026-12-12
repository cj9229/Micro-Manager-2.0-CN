$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$ErrorActionPreference = 'Continue'

$vsPath = 'C:\Program Files\Microsoft Visual Studio\18\Community'
$proj = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCoreJ_wrap\MMCoreJ_wrap.vcxproj'
$log = 'C:\Users\PC\Desktop\2\tools\core_build2.log'

Push-Location "$vsPath\Common7\Tools"
. .\Launch-VsDevShell.ps1 -VsInstallationPath $vsPath -Arch amd64 -HostArch amd64 | Out-Null
Pop-Location

Write-Output ('PlatformToolset env = ' + $env:PlatformToolset)
Write-Output ('VCToolsVersion env = ' + $env:VCToolsVersion)

Write-Output '=== Build MMCoreJ_wrap ==='
& msbuild $proj /t:Build /p:Configuration=Release /p:Platform=x64 /v:minimal /flp:"LogFile=$log" 2>&1
Write-Output ('CORE_EXIT=' + $LASTEXITCODE)
