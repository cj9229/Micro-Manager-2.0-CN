$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
Get-ChildItem $root -Recurse -File -Filter '*.java' |
   Select-String -Pattern 'setLookAndFeel|UIManager.put|FlatLaf|FlatIntelliJLaf|Font\(' |
   ForEach-Object { Write-Output ($_.Filename + ':' + $_.LineNumber + ': ' + $_.Line.Trim()) }
