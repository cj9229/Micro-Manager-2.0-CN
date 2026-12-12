$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
Write-Output '=== FlatLaf / setLookAndFeel / Dark / theme usage ==='
Get-ChildItem $root -Recurse -File -Filter '*.java' |
   Select-String -Pattern 'FlatDarkLaf|FlatLightLaf|FlatAnimatedLaf|setLookAndFeel|UIManager\.put|com\.formdev' |
   ForEach-Object { Write-Output ($_.Filename + ':' + $_.LineNumber + ': ' + $_.Line.Trim()) }
