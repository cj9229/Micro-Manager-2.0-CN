$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$src = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCoreJ_wrap\build\intermediates\Release\x64\MMCoreJ_wrap\Swig'
$dst = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\build\intermediates\Swig'
if (-not (Test-Path $dst)) { New-Item -ItemType Directory -Force -Path $dst | Out-Null }
Copy-Item "$src\*.java" $dst -Force
Write-Output ('COPIED_JAVA=' + (Get-ChildItem $dst -Filter '*.java').Count)

# Also stage the DLL where Ant expects it
$dllSrc = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCoreJ_wrap\build\Release\x64\MMCoreJ_wrap.dll'
$dllDstDir = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\build\Release\x64'
if (-not (Test-Path $dllDstDir)) { New-Item -ItemType Directory -Force -Path $dllDstDir | Out-Null }
Copy-Item $dllSrc $dllDstDir -Force
Write-Output ('DLL_STAGED=' + (Test-Path "$dllDstDir\MMCoreJ_wrap.dll"))
