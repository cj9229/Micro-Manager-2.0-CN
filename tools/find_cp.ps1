$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Select-String -Path 'C:\Users\PC\Desktop\2\micro-manager-main\buildscripts\buildprops.xml' -Pattern 'thirdpartypublic' -Context 0,3 | ForEach-Object { Write-Output $_.Line; $_.Context.PostContext | ForEach-Object { Write-Output ('   ' + $_) } }
