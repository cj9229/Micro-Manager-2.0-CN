$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$env:JAVA_HOME = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2'
$env:PATH = "$env:JAVA_HOME\bin;C:\Program Files\Microsoft Visual Studio\18\Community\MSBuild\Current\Bin;$env:PATH"
$ErrorActionPreference = 'Continue'
Set-Location 'C:\Users\PC\Desktop\2\micro-manager-main'

$ant = 'C:\Users\PC\Desktop\2\tools\apache-ant-1.10.14\bin\ant.bat'
$msbuild = 'C:\Program Files\Microsoft Visual Studio\18\Community\MSBuild\Current\Bin\MSBuild.exe'

Write-Output '=== MSBuild version check ==='
& $msbuild -version 2>&1 | Select-Object -Last 3

Write-Output '=== Step 1: build-buildtools ==='
& $ant build-buildtools > C:\Users\PC\Desktop\2\tools\step1.log 2>&1
Write-Output ('STEP1_EXIT=' + $LASTEXITCODE)

Write-Output '=== Step 2: build-cpp (MMCoreJ DLL) ==='
& $ant build-cpp > C:\Users\PC\Desktop\2\tools\step2.log 2>&1
Write-Output ('STEP2_EXIT=' + $LASTEXITCODE)
