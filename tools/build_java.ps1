$ErrorActionPreference = 'Continue'
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$env:JAVA_HOME = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2'
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
Set-Location 'C:\Users\PC\Desktop\2\micro-manager-main'

$ant = 'C:\Users\PC\Desktop\2\tools\apache-ant-1.10.14\bin\ant.bat'

Write-Output '=== BUILD BUILDTOOLS ==='
& $ant build-buildtools > C:\Users\PC\Desktop\2\tools\buildtools.log 2>&1
Write-Output ('BUILDTOOLS_EXIT=' + $LASTEXITCODE)

Write-Output '=== BUILD MMSTUDIO ==='
& $ant -f mmstudio/build.xml jar > C:\Users\PC\Desktop\2\tools\mmstudio_build.log 2>&1
Write-Output ('MMSTUDIO_EXIT=' + $LASTEXITCODE)
