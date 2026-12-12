$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$ErrorActionPreference = 'Continue'
$msbuild = 'C:\Program Files\Microsoft Visual Studio\18\Community\MSBuild\Current\Bin\MSBuild.exe'
$env:PATH = 'C:\Program Files\Microsoft Visual Studio\18\Community\VC\Tools\MSVC\14.52.37025\bin\Hostx64\x64;' + $env:PATH
$proj = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCoreJ_wrap\MMCoreJ_wrap.vcxproj'

Write-Output '=== Build MMCoreJ_wrap (x64 Release, toolset v180) ==='
& $msbuild $proj `
   /t:Build `
   /p:Configuration=Release `
   /p:Platform=x64 `
   /p:PlatformToolset=v180 `
   /v:minimal `
   /flp:LogFile=C:\Users\PC\Desktop\2\tools\core_build.log ` 2>&1
Write-Output ('CORE_EXIT=' + $LASTEXITCODE)
