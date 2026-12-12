$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Get-ChildItem 'C:\Users\PC\Desktop\2\micro-manager-main\dependencies\artifacts' -Recurse -File | Where-Object { $_.Name -match 'iconloader' } | ForEach-Object { Write-Output $_.FullName }
Write-Output '--- in buildprops ---'
Select-String -Path 'C:\Users\PC\Desktop\2\micro-manager-main\buildscripts\buildprops.xml','C:\Users\PC\Desktop\2\micro-manager-main\buildscripts\Ant\windowsprops.xml' -Pattern 'iconloader|3rdpartypublic' | ForEach-Object { Write-Output $_.Line }
