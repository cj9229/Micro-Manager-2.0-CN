$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$files = @{
   'MMCore' = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCore\MMCore.vcxproj'
   'MMCoreJ_wrap' = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCoreJ_wrap\MMCoreJ_wrap.vcxproj'
   'MMDevice' = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMDevice\MMDevice-SharedRuntime.vcxproj'
}
foreach ($k in $files.Keys) {
   Write-Output "=== $k ==="
   Select-String -Path $files[$k] -Pattern 'ConfigurationType|RuntimeLibrary' | ForEach-Object { Write-Output ('  ' + $_.Line.Trim()) }
}
