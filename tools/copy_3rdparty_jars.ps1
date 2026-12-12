$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$src = 'C:\Users\PC\Desktop\2\3rdpartypublic\classext'
$compileDir = 'C:\Users\PC\Desktop\2\micro-manager-main\dependencies\artifacts\compile'
$optionalDir = 'C:\Users\PC\Desktop\2\micro-manager-main\dependencies\artifacts\optional'
if (-not (Test-Path $compileDir)) { New-Item -ItemType Directory -Force -Path $compileDir | Out-Null }
if (-not (Test-Path $optionalDir)) { New-Item -ItemType Directory -Force -Path $optionalDir | Out-Null }

Copy-Item "$src\iconloader.jar" "$compileDir\iconloader.jar" -Force
Copy-Item "$src\DT1.2.jar" "$optionalDir\DT1.2.jar" -Force
Copy-Item "$src\jxinput.jar" "$optionalDir\jxinput.jar" -Force

Write-Output ('iconloader in compile: ' + (Test-Path "$compileDir\iconloader.jar"))
Write-Output ('DT1.2 in optional: ' + (Test-Path "$optionalDir\DT1.2.jar"))
Write-Output ('jxinput in optional: ' + (Test-Path "$optionalDir\jxinput.jar"))
