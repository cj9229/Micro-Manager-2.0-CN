$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Select-String -Path 'C:\Users\PC\Desktop\2\micro-manager-main\buildscripts\Ant\windowsprops.xml' -Pattern 'name="mm.outdir"' | ForEach-Object { Write-Output $_.Line }
