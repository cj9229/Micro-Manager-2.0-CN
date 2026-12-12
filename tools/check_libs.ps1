$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Write-Output '=== MMCore.lib size ==='
Get-Item 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCore\build\Release\x64\MMCore.lib' -ErrorAction SilentlyContinue | Select-Object Name,Length | Format-Table -AutoSize
Write-Output '=== MMDevice lib size ==='
Get-ChildItem 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMDevice\build\Release\x64' -File -ErrorAction SilentlyContinue | Select-Object Name,Length | Format-Table -AutoSize
Write-Output '=== MMCore obj count ==='
$objdir = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCore\build\intermediates\Release\x64'
if (Test-Path $objdir) { (Get-ChildItem $objdir -Recurse -File -Filter '*.obj').Count } else { Write-Output 'no obj dir' }
Write-Output '=== 3rdpartypublic contents ==='
Get-ChildItem 'C:\Users\PC\Desktop\2\3rdpartypublic' -Directory -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Name
