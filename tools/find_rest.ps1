$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$base = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
Write-Output '=== MainFrame "Close" ==='
Select-String -Path "$base\org\micromanager\internal\MainFrame.java" -Pattern '"Close"' | ForEach-Object { Write-Output ($_.LineNumber.ToString() + ': ' + $_.Line.Trim()) }
Write-Output '=== ConfigGroupPad buttons ==='
Select-String -Path "$base\org\micromanager\internal\ConfigGroupPad.java" -Pattern 'Group:|Preset:|"Edit"|groupLabel|presetLabel' | ForEach-Object { Write-Output ($_.LineNumber.ToString() + ': ' + $_.Line.Trim()) }
Write-Output '=== DefaultMDAPlugin type ==='
Get-ChildItem $base -Recurse -File -Filter 'DefaultMDAPlugin.java' | ForEach-Object { Get-Content $_.FullName | Select-Object -First 60 }
