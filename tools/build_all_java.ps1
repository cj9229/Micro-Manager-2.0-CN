$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$ErrorActionPreference = 'Continue'
$env:JAVA_HOME = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2'
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
Set-Location 'C:\Users\PC\Desktop\2\micro-manager-main'
$ant = 'C:\Users\PC\Desktop\2\tools\apache-ant-1.10.14\bin\ant.bat'

Write-Output '=== build-java (all Java projects) ==='
# mm.build.mode determines the version string; nightly gives "2.0.3 <builddate>"
& $ant '-Dmm.build.mode=nightly' build-java > C:\Users\PC\Desktop\2\tools\build_java_all.log 2>&1
Write-Output ('BUILD_JAVA_ALL_EXIT=' + $LASTEXITCODE)
Select-String -Path C:\Users\PC\Desktop\2\tools\build_java_all.log -Pattern 'Version set to' | ForEach-Object { Write-Output $_.Line }
