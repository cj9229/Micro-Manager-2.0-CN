$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$base = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
Write-Output '=== "Close" literal across mmstudio ==='
Get-ChildItem $base -Recurse -File -Filter '*.java' |
   Select-String -Pattern '"Close"' |
   ForEach-Object { Write-Output ($_.Filename + ':' + $_.LineNumber + ': ' + $_.Line.Trim()) }
Write-Output '=== Shutter panel in MainFrame ==='
Select-String -Path "$base\org\micromanager\internal\MainFrame.java" -Pattern 'shutter|Shutter' | ForEach-Object { Write-Output ($_.LineNumber.ToString() + ': ' + $_.Line.Trim()) } | Select-Object -First 25
