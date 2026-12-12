$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Select-String -Path 'C:\Users\PC\Desktop\2\micro-manager-main\buildscripts\buildprops.xml','C:\Users\PC\Desktop\2\micro-manager-main\buildscripts\Ant\windowsprops.xml' -Pattern 'mm.swig.javasrcdir' | ForEach-Object { Write-Output $_.Line }
Write-Output '--- SWIG root staging dir contents ---'
$dir = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\build\intermediates\Swig'
Get-ChildItem $dir | Select-Object -First 8 Name,PSIsContainer | Format-Table -AutoSize
Write-Output '--- SWIG file package line sample ---'
$f = Get-ChildItem $dir -Filter 'MMCoreJ.java' -ErrorAction SilentlyContinue | Select-Object -First 1
if ($f) { Get-Content $f.FullName -TotalCount 6 }
