$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Write-Output '=== JDK 11 bin CRT-like DLLs ==='
Get-ChildItem 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2\bin' -File -ErrorAction SilentlyContinue |
   Where-Object { $_.Name -match 'msvcp|vcruntime|concrt|ucrt|msvcr' } |
   ForEach-Object { Write-Output ($_.Name + '  ' + $_.Length) }
Write-Output '=== JDK 21 bin CRT-like DLLs ==='
Get-ChildItem 'C:\Users\PC\Desktop\2\tools\jdk-21.0.2\bin' -File -ErrorAction SilentlyContinue |
   Where-Object { $_.Name -match 'msvcp|vcruntime|concrt|ucrt|msvcr' } |
   ForEach-Object { Write-Output ($_.Name + '  ' + $_.Length) }
Write-Output '=== build/Java CRT-like DLLs ==='
Get-ChildItem 'C:\Users\PC\Desktop\2\micro-manager-main\build\Java' -File -ErrorAction SilentlyContinue |
   Where-Object { $_.Name -match 'msvcp|vcruntime|concrt|ucrt|msvcr' } |
   ForEach-Object { Write-Output ($_.Name + '  ' + $_.Length) }
