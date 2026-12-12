$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$env:JAVA_HOME = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2'
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
$ErrorActionPreference = 'Continue'
Set-Location 'C:\Users\PC\Desktop\2\micro-manager-main'

$ant = 'C:\Users\PC\Desktop\2\tools\apache-ant-1.10.14\bin\ant.bat'
Write-Output '=== build-cpp ==='
& $ant build-cpp > C:\Users\PC\Desktop\2\tools\step2.log 2>&1
Write-Output ('CPP_EXIT=' + $LASTEXITCODE)
