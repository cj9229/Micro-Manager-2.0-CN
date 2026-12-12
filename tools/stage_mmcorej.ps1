$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$jar = 'C:\Users\PC\Desktop\2\micro-manager-main\build\artifacts\MMCoreJ.jar'
$dstDir = 'C:\Users\PC\Desktop\2\micro-manager-main\build\Java'
if (-not (Test-Path $dstDir)) { New-Item -ItemType Directory -Force -Path $dstDir | Out-Null }
Copy-Item $jar "$dstDir\MMCoreJ.jar" -Force
Write-Output ('MMCOREJ_JAR_AT_EXPECTED=' + (Test-Path "$dstDir\MMCoreJ.jar"))

# Stage DLL needed at runtime alongside the jar
$dllSrc = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCoreJ_wrap\build\Release\x64\MMCoreJ_wrap.dll'
Copy-Item $dllSrc "$dstDir\MMCoreJ_wrap.dll" -Force
Write-Output ('DLL_STAGED=' + (Test-Path "$dstDir\MMCoreJ_wrap.dll"))
